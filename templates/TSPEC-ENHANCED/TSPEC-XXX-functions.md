# TSPEC-XXX: [Service Name] Microservice Function Specification

Refer also to the:
- [Technical Specification](TSPEC-XXX.md)
- [Table Schema](TSPEC-XXX-table-schema.md)
- [Security Considerations](TSPEC-XXX-security.md)
- [Appendix](TSPEC-XXX-appendix.md)

## Contents

[[_TOC_]]

---

# Function Documentation Template

For each Lambda function, document the following:

1. **Basic Information** - File location, function name, use case
2. **Configuration** - Memory, timeout, concurrency settings
3. **Endpoints** - Public API endpoints (if applicable)
4. **Inputs** - Request parameters and body
5. **Restrictions** - Role/feature flag requirements
6. **Logic** - Step-by-step processing flow
7. **Responses** - HTTP status codes and response bodies
8. **Error Handling** - Expected errors and handling
9. **Audit Events** - What gets logged
10. **Dependencies** - Other services called
11. **Performance** - Expected volume and SLA

---

## [Function Name - e.g., CreateEntity]

### Basic Information

| Setting | Value |
| ------- | ----- |
| **Source File** | `src/adapters/primary/api/[entity]/create.ts` |
| **Function Name (Lambda)** | `ms-[service]-{env}-Create[Entity]Function-{id}` |
| **Handler** | `handler` function exported from source file |
| **Use Case** | [Brief description of what this function does] |
| **Type** | API Endpoint / Event Handler / Scheduled Task / Internal |

### Function Configuration

| Setting | Value | Reason for Override |
| ------- | ----- | ------------------- |
| Runtime | nodejs22.x | Default |
| Architecture | arm64 | Default |
| Memory | 512MB / **1024MB** | [If overridden - explain why] |
| Timeout | 10s / **30s** | [If overridden - explain why] |
| Reserved Concurrency | None / **[X]** | [If set - explain why] |
| Provisioned Concurrency | No / **[X]** | [If set - explain why] |
| Run in VPC | No / **Yes** | [If yes - explain why] |
| Should be kept warm? | No / **Yes** | [If yes - explain why] |

### Public Endpoints

> Only applicable if this function is exposed via API Gateway.

| Method | Path | Auth Required | Rate Limit |
| ------ | ---- | ------------- | ---------- |
| POST | `/api/v1/[resource]` | Yes | [X] req/sec |
| GET | `/api/v1/[resource]/{id}` | Yes | [X] req/sec |

**Full URL Example**: `https://api.spacetalkwatch.com/api/v1/[resource]`

### Request Inputs

#### Path Parameters

| Parameter | Type | Required | Validation | Description |
| --------- | ---- | -------- | ---------- | ----------- |
| `id` | string (UUID) | Yes | UUID v4 format | Unique identifier of the resource |

#### Query Parameters

| Parameter | Type | Required | Default | Validation | Description |
| --------- | ---- | -------- | ------- | ---------- | ----------- |
| `limit` | number | No | 20 | Min: 1, Max: 100 | Number of results to return |
| `offset` | number | No | 0 | Min: 0 | Pagination offset |
| `filter` | string | No | - | Max length: 256 | Filter expression |

#### Request Headers

| Header | Required | Description |
| ------ | -------- | ----------- |
| `Authorization` | No (cookie used) | JWT token if not using cookie auth |
| `X-Request-ID` | No | Client request ID for tracing |

#### Request Body

```json
{
  "field1": "string",
  "field2": 123,
  "nested": {
    "field3": true
  }
}
```

**Schema Validation**: Validated using Zod schema defined in `src/core/schemas/[entity].schema.ts`

### Access Restrictions

#### Role Requirements

> What roles are required to execute this function?

| Role | Permission Level | Description |
| ---- | ---------------- | ----------- |
| global-admin | Full access | Can perform any operation |
| global-support | Read + specific actions | Can view and perform support functions |
| org-admin | Org-scoped access | Can manage resources in their org |
| user | Owner-only access | Can only access their own resources |

**Default Behavior**: If no role specified, accessible to authenticated users

**Implementation Location**: `src/adapters/primary/api/[entity]/create.ts:XX`

#### Feature Flag Requirements

> What feature flags control access to this function?

| Flag | Default | Required State | Behavior if Disabled |
| ---- | ------- | -------------- | -------------------- |
| `ms-[service]:enable-[feature]` | false | true | Return 403 Forbidden with message |

**Feature Flag Check Location**: `src/adapters/primary/api/[entity]/create.ts:XX`

#### Additional Authorization

- [ ] **Ownership Check**: User must own the resource
- [ ] **Organization Check**: User must belong to the organization
- [ ] **Subscription Check**: User must have active subscription
- [ ] **Device Check**: Device must be registered and active

### Processing Logic

> Step-by-step description of what the function does.

1. **Validate Input**
   - Parse and validate request body against Zod schema
   - Validate path/query parameters
   - Check for required fields

2. **Authorization**
   - Extract user context from JWT token (via ms-common)
   - Verify user has required role(s)
   - Check feature flags if applicable
   - Perform ownership/organization checks

3. **Business Logic**
   - [Specific business rule 1]
   - [Specific business rule 2]
   - Call domain service: `[ServiceName].[methodName]()`

4. **Data Access**
   - Query/Write to DynamoDB via ElectroDB repository
   - Transaction handling if multiple writes required
   - Idempotency key check if applicable

5. **External Service Calls** (if applicable)
   - Call ms-graph to validate user: `GetUserDetails`
   - Call external API: [ServiceName]

6. **Event Publishing** (if applicable)
   - Publish event to SNS topic: `[topic-name]`
   - Publish audit event to audit trail

7. **Response Construction**
   - Map domain entity to API response DTO
   - Return success response with appropriate status code

### Response Specifications

#### Success Responses

**201 Created**
```json
{
  "id": "uuid-v4",
  "field1": "value",
  "createdAt": "2025-10-26T12:00:00Z",
  "updatedAt": "2025-10-26T12:00:00Z"
}
```

**200 OK**
```json
{
  "data": [...],
  "pagination": {
    "total": 100,
    "limit": 20,
    "offset": 0,
    "hasMore": true
  }
}
```

#### Error Responses

| Status Code | Error Type | Condition | Response Body |
| ----------- | ---------- | --------- | ------------- |
| 400 | BadRequestError | Invalid input data | `{"error": "Validation failed", "details": [...]}` |
| 401 | UnauthorizedError | Missing or invalid auth token | `{"error": "Unauthorized"}` |
| 403 | ForbiddenError | Insufficient permissions | `{"error": "Forbidden: requires admin role"}` |
| 404 | NotFoundError | Resource doesn't exist | `{"error": "Resource not found"}` |
| 409 | ConflictError | Resource already exists | `{"error": "Resource already exists"}` |
| 422 | UnprocessableEntityError | Business rule violation | `{"error": "Cannot delete: resource in use"}` |
| 429 | TooManyRequestsError | Rate limit exceeded | `{"error": "Rate limit exceeded", "retryAfter": 60}` |
| 500 | InternalServerError | Unexpected error | `{"error": "Internal server error"}` |
| 503 | ServiceUnavailableError | Dependency unavailable | `{"error": "Service temporarily unavailable"}` |

### Error Handling

#### Expected Errors

| Error Scenario | Handling Strategy | User Impact |
| -------------- | ----------------- | ----------- |
| Invalid input data | Validate with Zod, return 400 | Clear validation message |
| Resource not found | Check existence, return 404 | User notified item doesn't exist |
| Duplicate resource | Check uniqueness, return 409 | User notified item already exists |
| DynamoDB throttling | Exponential backoff retry (3x) | Transparent to user if successful |
| External service timeout | Retry with timeout, fallback if available | May return 503 if critical |

#### Error Logging

- **4xx errors**: Log at WARN level with request context
- **5xx errors**: Log at ERROR level with full stack trace
- **Sensitive data**: Always masked in error logs

### Audit Trail Events

> What events are recorded for compliance and security monitoring?

| Event ID | Trigger | Data Captured | Retention |
| -------- | ------- | ------------- | --------- |
| `[service]:[entity]:created` | Successful creation | userId, entityId, timestamp, changes | 7 years |
| `[service]:[entity]:updated` | Successful update | userId, entityId, timestamp, changes | 7 years |
| `[service]:[entity]:deleted` | Successful deletion | userId, entityId, timestamp | 7 years |
| `[service]:[entity]:accessed` | PII accessed | userId, entityId, timestamp | 7 years |
| `[service]:[entity]:failed` | Operation failed | userId, errorType, timestamp | 1 year |

**Audit Event Schema**: See [Appendix](TSPEC-XXX-appendix.md)

### Dependencies

#### Internal Service Dependencies

| Service | Function Called | Purpose | Timeout | Fallback |
| ------- | --------------- | ------- | ------- | -------- |
| ms-graph | GetUserDetails | Validate user exists | 5s | Return error |
| ms-audit | RecordEvent | Log audit event | 3s | Fire-and-forget |

#### External Service Dependencies

| Service | API/Method | Purpose | Timeout | Fallback |
| ------- | ---------- | ------- | ------- | -------- |
| [Service] | [Endpoint] | [Purpose] | [Timeout] | [Fallback strategy] |

#### Infrastructure Dependencies

- **DynamoDB Table**: `ms-[service]-{env}-[table]-{id}`
- **SNS Topic**: `ms-[service]-{env}-[topic]`
- **SQS Queue**: `ms-[service]-{env}-[queue]`
- **S3 Bucket**: [If applicable]

### Performance Characteristics

| Metric | Target | Current (p95) | Notes |
| ------ | ------ | ------------- | ----- |
| Execution Time | < 500ms | [X]ms | Measured in production |
| Cold Start Time | < 2s | [X]ms | With ARM64 architecture |
| Memory Usage | < 256MB | [X]MB | Peak memory consumption |
| Expected Volume | [X] req/sec | [X] req/sec | Peak traffic |
| Concurrency | [X] concurrent | [X] concurrent | Max observed |

### Idempotency

> How does this function handle duplicate requests?

- [ ] **Idempotent**: Safe to retry, uses idempotency key in request
  - **Key Location**: Header `Idempotency-Key` or body field `idempotencyKey`
  - **Storage**: DynamoDB with TTL of 24 hours
  - **Behavior**: Returns cached response for duplicate requests

- [ ] **Not Idempotent**: Duplicate requests create new resources
  - **Mitigation**: Client should not retry without checking outcome

### Rate Limiting

> What rate limits apply to this function?

| Limit Type | Threshold | Window | Scope | Action on Exceed |
| ---------- | --------- | ------ | ----- | ---------------- |
| Per User | 100 req | 1 minute | userId | 429 with Retry-After header |
| Per IP | 1000 req | 1 minute | IP address | 429 with Retry-After header |
| Global | 10000 req | 1 minute | Service-wide | API Gateway throttling |

### Testing

#### Unit Tests

**Test File**: `test/adapters/primary/api/[entity]/create.test.ts`

**Coverage**: [X]%

**Key Test Cases**:
- [ ] Valid input creates entity successfully
- [ ] Invalid input returns 400 with validation errors
- [ ] Unauthorized request returns 401
- [ ] User without required role returns 403
- [ ] Duplicate entity returns 409
- [ ] DynamoDB error returns 500
- [ ] Audit event is recorded on success

#### Integration Tests

**Test File**: `test/integration/[entity].integration.test.ts`

**Key Test Cases**:
- [ ] End-to-end flow with real DynamoDB (local)
- [ ] Idempotency behavior verified
- [ ] Transaction rollback on error

### Monitoring & Alerting

#### CloudWatch Metrics

| Metric | Alarm Threshold | Action |
| ------ | --------------- | ------ |
| Errors | > 10 in 5 min | PagerDuty alert |
| Duration | p95 > 1000ms | Slack notification |
| Throttles | > 0 | Investigate concurrency |

#### Custom Metrics

| Metric Name | Description | Dimensions |
| ----------- | ----------- | ---------- |
| `[Entity]Created` | Count of entities created | environment, region |
| `ValidationFailures` | Count of validation errors | environment, errorType |

### Sequence Diagram

```mermaid
sequenceDiagram
    participant Client
    participant APIGateway
    participant Lambda
    participant Authorizer
    participant DynamoDB
    participant SNS

    Client->>APIGateway: POST /api/v1/resource
    APIGateway->>Authorizer: Verify JWT token
    Authorizer-->>APIGateway: User context
    APIGateway->>Lambda: Invoke with event
    Lambda->>Lambda: Validate input
    Lambda->>Lambda: Check authorization
    Lambda->>DynamoDB: Create entity
    DynamoDB-->>Lambda: Success
    Lambda->>SNS: Publish audit event
    SNS-->>Lambda: Acknowledged
    Lambda-->>APIGateway: 201 Created
    APIGateway-->>Client: Response
```

---

## [Next Function Name]

[Repeat the above template for each function...]

---

# Event Handlers

## [Event Handler Name - e.g., ProcessOrderCreated]

> Document event-driven functions separately as they have different characteristics.

### Basic Information

| Setting | Value |
| ------- | ----- |
| **Source File** | `src/adapters/primary/events/[event-name]/handler.ts` |
| **Function Name (Lambda)** | `ms-[service]-{env}-[EventHandler]Function-{id}` |
| **Use Case** | [What event triggers this and what does it do] |
| **Trigger** | SQS Queue / SNS Topic / EventBridge Rule / DynamoDB Stream |

### Event Source Configuration

| Setting | Value |
| ------- | ----- |
| **Event Source Type** | SQS / SNS / EventBridge / DynamoDB Stream |
| **Source ARN** | [ARN of the source] |
| **Batch Size** | [X messages] |
| **Batch Window** | [X seconds] |
| **Max Concurrency** | [X concurrent executions] |
| **Retry Policy** | [X retries with exponential backoff] |
| **DLQ** | [ARN of dead letter queue] |

### Event Schema

```json
{
  "eventType": "[event-type]",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:00:00Z",
  "data": {
    "field1": "value",
    "field2": 123
  },
  "metadata": {
    "correlationId": "uuid",
    "source": "ms-[source-service]"
  }
}
```

### Processing Logic

1. **Parse Event**
   - Validate event schema
   - Extract business data

2. **Idempotency Check**
   - Check if event already processed using `correlationId`
   - If yes, acknowledge and return (at-least-once delivery)

3. **Business Logic**
   - [Process the event]
   - [Update state]

4. **Downstream Actions**
   - Call other services if needed
   - Publish new events

5. **Mark Complete**
   - Return success to remove message from queue
   - On error, throw exception to retry

### Error Handling

| Error Type | Retry Strategy | DLQ After |
| ---------- | -------------- | --------- |
| Transient (timeout, throttle) | Exponential backoff | 3 retries |
| Permanent (validation error) | No retry, send to DLQ | Immediate |
| Partial failure (batch) | Return partial batch failure | Per message |

---

# Scheduled Tasks

## [Scheduled Task Name - e.g., CleanupExpiredSessions]

### Basic Information

| Setting | Value |
| ------- | ----- |
| **Source File** | `src/adapters/primary/scheduled/[task-name]/handler.ts` |
| **Function Name (Lambda)** | `ms-[service]-{env}-[Task]Function-{id}` |
| **Use Case** | [What maintenance task this performs] |
| **Schedule** | [Cron expression] |

### Schedule Configuration

| Setting | Value |
| ------- | ----- |
| **Schedule Type** | CloudWatch Events Rule / EventBridge Rule |
| **Cron Expression** | `cron(0 2 * * ? *)` - Daily at 2 AM UTC |
| **Enabled** | Yes / No |
| **Timezone** | UTC |

### Processing Logic

[Document the cleanup/maintenance logic]

### Monitoring

- [ ] Execution success/failure logged to CloudWatch
- [ ] Metrics published for items processed
- [ ] Alert on consecutive failures

---

# Internal Functions

## [Internal Function Name - e.g., ValidateUserAccess]

> Document internal helper functions that are invoked by other services.

### Basic Information

| Setting | Value |
| ------- | ----- |
| **Source File** | `src/core/services/[service-name].ts` |
| **Function Name (Export)** | `validateUserAccess` |
| **Invoked By** | [List of services that invoke this] |
| **Use Case** | [What this helper does] |

### Invocation Pattern

**Direct Lambda Invocation**: Other services call this via IAM-authenticated invoke

**IAM Permissions Required**: `lambda:InvokeFunction` on this function ARN

### Input Parameters

```typescript
interface ValidateUserAccessInput {
  userId: string;
  resourceId: string;
  action: 'read' | 'write' | 'delete';
}
```

### Output

```typescript
interface ValidateUserAccessOutput {
  allowed: boolean;
  reason?: string;
}
```

### Processing Logic

[Document the validation logic]

---

# Summary

## Function Inventory

| Function Name | Type | Trigger | Avg Execution Time | Avg Invocations/Day |
| ------------- | ---- | ------- | ------------------ | ------------------- |
| Create[Entity] | API | API Gateway | [X]ms | [X] |
| Get[Entity] | API | API Gateway | [X]ms | [X] |
| Update[Entity] | API | API Gateway | [X]ms | [X] |
| Delete[Entity] | API | API Gateway | [X]ms | [X] |
| Process[Event] | Event Handler | SQS | [X]ms | [X] |
| Cleanup[Task] | Scheduled | EventBridge | [X]s | 1 |

## API Endpoint Summary

| Method | Path | Function | Auth | Rate Limit |
| ------ | ---- | -------- | ---- | ---------- |
| GET | `/api/v1/[resource]` | List[Entity] | Yes | 100/min |
| GET | `/api/v1/[resource]/{id}` | Get[Entity] | Yes | 100/min |
| POST | `/api/v1/[resource]` | Create[Entity] | Yes | 50/min |
| PUT | `/api/v1/[resource]/{id}` | Update[Entity] | Yes | 50/min |
| DELETE | `/api/v1/[resource]/{id}` | Delete[Entity] | Yes | 20/min |

---

**Last Updated**: [Date]

**Maintained By**: [Team/Individual]
