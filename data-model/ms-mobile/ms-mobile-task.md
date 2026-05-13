## Entity: Task

Scheduling Center task entity for managing task lifecycle, execution mechanisms, and time-based scheduling.

ElectroDB Entity ID: TASK

### Patterns

Should support the following access patterns:

| Access Patterns                              | Table/GSI | Operation          | Key Condition                                                                                                              | Filter | Notes |
| -------------------------------------------- | --------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------- | ------ | ----- |
| Get task by ID                               | Table     | GetItem            | PK: $ms-mobile#tasktype_TASKTYPE<br>SK: $task_1#taskid_TASKID                                                              | -      | -     |
| Get tasks by type and status                 | GSI2      | Query              | PK: $ms-mobile#tasktype_TASKTYPE#status_STATUS<br>SK: begins with $task_1                                                  | -      | Used by admin to query tasks |
| Get executable tasks by bucket               | GSI3      | Query              | PK: $ms-mobile#executebucket_EXEC#2024-01-15T10:05<br>SK: begins with $task_1                                              | -      | Used by cron job for execution |
| Claim task for execution (optimistic locking)| Table     | UpdateItem         | PK: $ms-mobile#tasktype_TASKTYPE<br>SK: $task_1#taskid_TASKID<br>Condition: status = PENDING AND nextExecuteTime = expected | -      | Prevents duplicate processing |

### Schema

| field                | type            | format                                    | Description                                                               |
| -------------------- | --------------- | ----------------------------------------- | ------------------------------------------------------------------------- |
| pk                   | string (PK)     | $ms-mobile#tasktype_TASKTYPE              | Partition key will be the task type                                       |
| sk                   | string (SK)     | $task_1#taskid_TASKID                     | Sort key is the task ID                                                   |
| gsi2pk               | string (GSI2PK) | $ms-mobile#tasktype_TASKTYPE#status_STATUS | GSI2 Partition key will be the task type and status                       |
| gsi2sk               | string (GSI2SK) | $task_1#updatedat_TIMESTAMP#taskid_TASKID | Sort key is the updatedAt timestamp and task ID                           |
| gsi3pk               | string (GSI3PK) | $ms-mobile#executebucket_BUCKET           | GSI3 Partition key will be the execute bucket (e.g., EXEC#2024-01-15T10:05) |
| gsi3sk               | string (GSI3SK) | $task_1#nextexecutetime_TIMESTAMP#taskid_TASKID | Sort key is the nextExecuteTime and task ID                          |
| taskId               | string          | SYN-1769938700515-627kal63b               | Unique task ID (auto-generated with prefix based on task type)            |
| taskType             | string          | SYNC_SERVICE_STATUS                       | Task type (SYNC_SERVICE_STATUS, etc.)                                     |
| status               | string          | PENDING                                   | Task status: PENDING, PROCESSING, COMPLETED, FAILED, CANCELLED            |
| executeCount         | number          | 2                                         | Number of execution attempts so far                                       |
| maxExecutions        | number          | 5                                         | Maximum number of executions allowed                                      |
| executionSchedule    | List[number]    | [0, 60000, 300000, 900000, 1800000, 3600000] | Delay in milliseconds before each execution attempt                   |
| nextExecuteTime      | ?number         | 1769938800000                             | UTC Unix Epoch timestamp in ms of when the next execution should occur    |
| executeBucket        | ?string         | EXEC#2024-01-15T10:05                     | Time bucket for efficient execution queries (5-minute granularity)        |
| queueUrl             | string          | https://sqs.ap-southeast-2.amazonaws.com/... | SQS queue URL to send execution messages to                            |
| executionMessages    | string          | JSON serialized List[ExecutionMessage]    | Execution history with level, message, code, timestamp, executeCount      |
| payload              | string          | JSON serialized Record<string, unknown>   | Business-specific data (opaque to Scheduling Center)                      |
| processingStartedAt  | ?number         | 1769938700515                             | UTC Unix Epoch timestamp in ms when task started processing               |
| processingTimeout    | number          | 3600000                                   | Processing timeout in milliseconds (default: 1 hour)                      |
| createdAt            | number          | 1769938700515                             | UTC Unix Epoch timestamp in ms of when this task was first created        |
| updatedAt            | ?number         | 1769938800515                             | UTC Unix Epoch timestamp in ms of when this task was last updated         |
| \_\_edb_e\_\_        | string          | TASK                                      | Entity Type used by ElectroDB                                             |
| \_\_edb_v\_\_        | string          | 1                                         | Entity Version used by ElectroDB                                          |

### ExecutionMessage Structure

Each entry in the `executionMessages` array:

| field        | type   | Description                                                    |
| ------------ | ------ | -------------------------------------------------------------- |
| level        | string | Log level: `info`, `warn`, or `error`                          |
| message      | string | Human-readable description of the execution result             |
| code         | string | Optional machine-readable code (e.g., `SYNC_COMPLETED`, `SYNC_ERROR`) |
| timestamp    | number | UTC Unix Epoch timestamp in ms                                 |
| executeCount | number | Which execution attempt this message corresponds to            |

### Execution Lifecycle

1. **Task Creation**: When `executionSchedule[0] === 0` and a `queueService` is available, the task is immediately delivered to SQS (status = `PROCESSING`, executeCount = 1). Otherwise, the task starts as `PENDING` with a calculated `nextExecuteTime`.
2. **Cron Execution**: The execution cron queries GSI3 by `executeBucket` to find PENDING tasks, claims them via optimistic locking (`claimForExecution`), and sends them to SQS.
3. **Consumer Processing**: The SQS consumer processes the task and calls back to the Scheduling Center:
   - `markAsCompleted` — task is done
   - `requestRequeue` — task needs another execution attempt (nextExecuteTime calculated from `executionSchedule[executeCount]`)
   - `markAsCancelled` — task is no longer needed
4. **Timeout Recovery**: The timeout cron checks for tasks stuck in `PROCESSING` beyond `processingTimeout`. If `executeCount < maxExecutions`, the task is rescheduled; otherwise it is marked `FAILED`.

### Execution Schedules

| Constant | Values | Usage |
| -------- | ------ | ----- |
| `DEFAULT_EXECUTION_SCHEDULE_MS` | [0, 60s, 5m, 15m, 30m, 1h] | Default for tasks without a custom schedule (immediate first execution) |
| `ORDER_SYNC_EXECUTION_SCHEDULE` | [30s, 1m, 5m, 15m, 30m, 1h, 5h, 10h, 24h] | Order sync tasks (activate, recharge, disconnect) — deferred first execution |

### Sample Object (Pending Task)

```json
{
  "pk": "$ms-mobile#tasktype_sync_service_status",
  "sk": "$task_1#taskid_syn-1769938700515-627kal63b",
  "gsi2pk": "$ms-mobile#tasktype_sync_service_status#status_pending",
  "gsi2sk": "$task_1#updatedat_1769938800515#taskid_syn-1769938700515-627kal63b",
  "gsi3pk": "$ms-mobile#executebucket_exec#2024-01-15t10:05",
  "gsi3sk": "$task_1#nextexecutetime_1769938800000#taskid_syn-1769938700515-627kal63b",
  "taskId": "SYN-1769938700515-627kal63b",
  "taskType": "SYNC_SERVICE_STATUS",
  "status": "PENDING",
  "executeCount": 2,
  "maxExecutions": 5,
  "executionSchedule": [30000, 60000, 300000, 900000, 1800000, 3600000, 18000000, 36000000, 86400000],
  "nextExecuteTime": 1769938800000,
  "executeBucket": "EXEC#2024-01-15T10:05",
  "queueUrl": "https://sqs.ap-southeast-2.amazonaws.com/123456789012/mobile-order-queue.fifo",
  "executionMessages": "[{\"level\":\"info\",\"message\":\"Provider has not yet completed the order — orderId=ORD-123, sid=SVC-456, providerOrderId=TF-789\",\"code\":\"AWAITING_PROVIDER\",\"timestamp\":1769938700515,\"executeCount\":1},{\"level\":\"error\",\"message\":\"Network timeout\",\"code\":\"SYNC_ERROR\",\"timestamp\":1769938750515,\"executeCount\":2}]",
  "payload": "{\"provider\":\"au-telstra-octane\",\"providerOrderId\":\"TF-789\"}",
  "processingStartedAt": null,
  "processingTimeout": 3600000,
  "createdAt": 1769938700515,
  "updatedAt": 1769938800515,
  "__edb_e__": "TASK",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1.8 KB (varies based on payload size and execution message history)
