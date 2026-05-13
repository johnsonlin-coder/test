## Entity: Target Results

Defines results for the target members

ElectroDB Entity ID: targetres

### Patterns

Should support the following access patterns:

| Access Patterns                             | Table/GSI | Operation    | Key Condition                                                                                                  | Filter | Notes                                                      |
| ------------------------------------------- | --------- | ------------ | -------------------------------------------------------------------------------------------------------------- | ------ | ---------------------------------------------------------- |
| Get target member results for multiple days | GSI1      | Query        | PK: $ms-wellness#tid_ULID<br>SK: between $targetres_1#userdate_YYYY-MM-DD and $targetres_1#userdate_YYYY-MM-DD | -      |                                                            |
| Get users targets results for multiple days | Table     | BatchGetItem | PK: $ms-wellness#uid_ULID<br>SK: begins with $targetres_1#userdate_YYYY-MM-DD                                  | -      | Code will need to construct the get requests for each day. |
| Update target results                       | Table     | UpdateItem   | PK: $ms-wellness#uid_ULID<br>SK: $targetres_1#userdate_YYYY-MM-DD#tid_ULID                                     | -      | -                                                          |

### Schema

| field                     | type            | format                                    | Description                                                                                                |
| ------------------------- | --------------- | ----------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| pk                        | string (PK)     | $ms-wellness#uid_ULID                     | Partition key will be the affected or acting entity. e.g. user impacted, user who acted or group acted on. |
| sk                        | string (SK)     | $targetres_1#userdate_YYYY-MM-DD#tid_ULID | Sort key is the sortable unique event ULID                                                                 |
| gsi1pk                    | string (GSI1PK) | $ms-wellness#tid_ULID                     | Partition key will be the ultimate parent of the affected entity. e.g. family or org                       |
| gsi1sk                    | string (GSI1SK) | $targetres_1#userdate_YYYY-MM-DD#uid_ULID | Sort key is the sortable unique event ULID and the target URI minus the parent entity.                     |
| tid                       | string          | ULID                                      | Unique ID for target                                                                                       |
| uid                       | string          | ULID                                      | Unique ID for user                                                                                         |
| userDate                  | string          | YYYY-MM-DD                                | Date based partitioning using the users timezone                                                           |
| dailyStepsCount           | ?number         | 1000                                      | OPTIONAL Actual daily step count                                                                           |
| dailyStepsResult          | ?number         | 1000                                      | Percentage result of target                                                                                |
| dailyMoodRecordingsCount  | ?number         | 1                                         | OPTIONAL Target number of times mood is recorded daily by target members                                   |
| dailyMoodRecordingsResult | ?number         | 1                                         | OPTIONAL Target number of times mood is recorded daily by target members                                   |
| dailyMaxHrCount           | ?number         | 95                                        | OPTIONAL Target max Heart rate to be achieved daily by target members                                      |
| dailyMaxHrResult          | ?number         | 95                                        | OPTIONAL Target max Heart rate to be achieved daily by target members                                      |
| hitTarget                 | boolean         | false                                     | Whether the daily target was met                                                                           |
| createdAt                 | number          | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was first created.                                       |
| updatedAt                 | number          | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                        |
| \_\_edb_e\_\_             | string          | TARGETRES                                 | Entity Type used by ElectroDb                                                                              |
| \_\_edb_v\_\_             | string          | 1                                         | Entity Version used by ElectroDb                                                                           |

### Sample Object

```json
{
    "pk": "$ms-wellness#uid_01jw5zqyhygw1zezm00pnbfnps",
    "sk": "$targetres_1#userdate_2025-01-01#tid_01jw5zq188vd2bskfgtqjqcx5g",
    "gsi1pk": "$ms-wellness#tid_01jw5zq188vd2bskfgtqjqcx5g",
    "gsi1sk": "$targetres_1#userdate_2025-01-01#uid_01jw5zqyhygw1zezm00pnbfnps",
    "tid": "01JW5ZQ188VD2BSKFGTQJQCX5G",
    "uid": "01JW5ZQYHYGW1ZEZM00PNBFNPS",
    "userDate": "2025-01-01",
    "dailyStepsCount": 7000,
    "dailyStepsResult": 1.3,
    "dailyMoodRecordingsCount": 1,
    "dailyMoodRecordingsResult": 1.0,
    "dailyMaxHrCount": 85,
    "dailyMaxHrResult": 0.8,
    "hitTarget": false,
    "createdAt": 1747398896789,
    "updatedAt": 1746580479503,
    "__edb_e__": "TARGETRES",
    "__edb_v__": "1"
}
```

Approximate Item Size: 0.7 KB
