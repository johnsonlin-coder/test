## Entity: Target

Specifies Health Targets such as group step challenge or individual targets

ElectroDB Entity ID: target

### Patterns

Should support the following access patterns:

| Access Patterns              | Table/GSI | Operation  | Key Condition                                                                                              | Filter | Notes |
| ---------------------------- | --------- | ---------- | ---------------------------------------------------------------------------------------------------------- | ------ | ----- |
| Get targets for a root group | Table     | Query      | PK: $ms-wellness#rgid_ULID<br>SK: begins with $target_1                                                    | -      | -     |
| Get active group targets     | GSI1      | Query      | PK: $ms-wellness#sgid_GROUPURI<br>SK: greater than than $target_1#enddate\_{CURRENT_EPOCH_TIMESTAMP_IN_MS} | -      | -     |
| Get all group targets        | GSI1      | Query      | PK: $ms-wellness#sgid_GROUPURI<br>SK: begins with $target_1                                                | -      | -     |
| Update activity target       | Table     | UpdateItem | PK: $ms-wellness#rgid_ULID<br>SK: $target_1#tid_ULID                                                       | -      | -     |

### Schema

| field               | type            | format                               | Description                                                                                                   |
| ------------------- | --------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------- |
| pk                  | string (PK)     | $ms-wellness#rgid_ULID               | Partition key will be the root parent group.                                                                  |
| sk                  | string (SK)     | $target_1#tid_ULID                   | Sort key is the unique target ULID                                                                            |
| gsi1pk              | string (GSI1PK) | $ms-wellness#sgid_GROUPURI           | Partition key will be the URI of the owner group                                                              |
| gsi1sk              | string (GSI1SK) | $target_1#enddate_TIMESTAMP#tid_ULID | Sort key is the end date and target ULID.                                                                     |
| tid                 | string          | ULID                                 | Unique ID for target                                                                                          |
| rgid                | string          | ULID                                 | Unique ID for root group that owns this target                                                                |
| sgid                | string          | GROUPURI                             | URI of group that owns this target e.g. ULID/ULID/ULID                                                        |
| name                | string          | free text                            | User friendly name for this target / challenge                                                                |
| dailySteps          | ?number         | 1000                                 | OPTIONAL Target daily step count for target members                                                           |
| dailyMoodRecordings | ?number         | 1                                    | OPTIONAL Target number of times mood is recorded daily by target members                                      |
| dailyMaxHr          | ?number         | 95                                   | OPTIONAL Target max Heart rate to be achieved daily by target members                                         |
| startDate           | number          | 1747398896789                        | UTC Unix Epoch timestamp in ms of when this target starts. Defaults to time created                           |
| endDate             | number          | 4102444799                        | UTC Unix Epoch timestamp in s of when this target ends. Defaults to 4102444799 (2099-12-31T23:59:59) |
| createdAt           | number          | 1747398896789                        | UTC Unix Epoch timestamp in ms of when this entry was first created.                                          |
| updatedAt           | number          | 1747398896789                        | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                           |
| \_\_edb_e\_\_       | string          | TARGET                               | Entity Type used by ElectroDb                                                                                 |
| \_\_edb_v\_\_       | string          | 1                                    | Entity Version used by ElectroDb                                                                              |

### Sample Object

```json
{
  "pk": "$ms-wellness#rgid_01jt2n4w66tyjq6ashzw233xsr",
  "sk": "$target_1#tid_01jw5zq188vd2bskfgtqjqcx5g",
  "gsi1pk": "$ms-audit#sgid_01jt2n4w66tyjq6ashzw233xsr/01jw61pwg641csqvrapxncj6cr/01jw5zq5wk6m9x0wempkh108fq",
  "gsi1sk": "$target_1#enddate_1747398896789#tid_01jw5zq188vd2bskfgtqjqcx5g",
  "tid": "01JW5ZQ188VD2BSKFGTQJQCX5G",
  "rgid": "01JT2N4W66TYJQ6ASHZW233XSR",
  "sgid": "01JT2N4W66TYJQ6ASHZW233XSR/01JW61PWG641CSQVRAPXNCJ6CR/01JW5ZQ5WK6M9X0WEMPKH108FQ",
  "name": "Smiths fitness challenge",
  "dailySteps": 5000,
  "dailyMoodRecordings": 1,
  "dailyMaxHr": 90,
  "startDate": 1747398896789,
  "endDate": 4102444799,
  "createdAt": 1747398896789,
  "updatedAt": 1746580479503,
  "__edb_e__": "TARGET",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.75 KB
