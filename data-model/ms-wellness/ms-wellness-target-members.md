## Entity: Target Members

Defines users who are the member of a target group

ElectroDB Entity ID: targetmem

### Patterns

Should support the following access patterns:

| Access Patterns             | Table/GSI | Operation  | Key Condition                                                                                       | Filter | Notes |
| --------------------------- | --------- | ---------- | --------------------------------------------------------------------------------------------------- | ------ | ----- |
| Get target members          | Table     | Query      | PK: $ms-wellness#tid_ULID<br>SK: begins with $targetmem_1                                           | -      | -     |
| Get users active targets    | GSI1      | Query      | PK: $ms-wellness#uid_ULID<br>SK: greater than $targetmem_1#enddate\_{CURRENT_EPOCH_TIMESTAMP_IN_MS} | -      | -     |
| Update target group members | Table     | UpdateItem | PK: $ms-wellness#tid_ULID<br>SK: $targetmem_1#uid_ULID                                              | -      | -     |

### Schema

| field         | type            | format                                  | Description                                                                                         |
| ------------- | --------------- | --------------------------------------- | --------------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-wellness#tid_ULID                   | Partition key will be the target ULID                                                               |
| sk            | string (SK)     | $targetmem_1#uid_ULID                   | Sort key will be the member user ULID                                                               |
| gsi1pk        | string (GSI1PK) | $ms-wellness#uid_ULID                   | Partition key will be the member user ULID                                                          |
| gsi1sk        | string (GSI1SK) | $targetmem_1#enddate_TIMESTAMP#tid_ULID | Sort key is the current target membership end date and the target ULID                              |
| tid           | string          | ULID                                    | Unique ID for target                                                                                |
| uid           | string          | ULID                                    | Unique ID for user                                                                                  |
| endDate       | number          | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this membership of target ends. Defaults ot target end date. |
| createdAt     | number          | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was first created.                                |
| updatedAt     | number          | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                 |
| \_\_edb_e\_\_ | string          | TARGETMEM                               | Entity Type used by ElectroDb                                                                       |
| \_\_edb_v\_\_ | string          | 1                                       | Entity Version used by ElectroDb                                                                    |

### Sample Object

```json
{
  "pk": "$ms-wellness#tid_01jw5zq188vd2bskfgtqjqcx5g",
  "sk": "$targetmem_1#uid_01jw5zqyhygw1zezm00pnbfnps",
  "gsi1pk": "$ms-wellness#uid_01jw5zqyhygw1zezm00pnbfnps",
  "gsi1sk": "$targetmem_1#enddate_1746580479503#tid_01jw5zq188vd2bskfgtqjqcx5g",
  "tid": "01JW5ZQ188VD2BSKFGTQJQCX5G",
  "uid": "01JW5ZQYHYGW1ZEZM00PNBFNPS",
  "createdAt": 1747398896789,
  "updatedAt": 1746580479503,
  "endDate": 1746580479503,
  "__edb_e__": "TARGETMEM",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.4 KB
