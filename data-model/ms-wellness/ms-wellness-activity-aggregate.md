## Entity: Activity Aggregate

Records activity events at a daily rate per device. Generally updated in 15 min granularity

ElectroDB Entity ID: actagg

### Patterns

Should support the following access patterns:

| Access Patterns                          | Table/GSI | Operation  | Key Condition                                                                                                | Filter | Notes |
| ---------------------------------------- | --------- | ---------- | ------------------------------------------------------------------------------------------------------------ | ------ | ----- |
| Get user activity for a given date range | Table     | Query      | PK: $ms-wellness#uid_ULID<br>SK: between $act_1#datepartition_2025-01-20 and $act_1#datepartition_2025-01-20 | -      |       |
| Update User Daily Activity               | Table     | UpdateItem | PK: $ms-wellness#uid_ULID<br>SK: $act_1#datepartition_2025-01-20                                             | -      | -     |

### Schema

| field         | type          | format                                          | Description                                                                                         |
| ------------- | ------------- | ----------------------------------------------- | --------------------------------------------------------------------------------------------------- |
| pk            | string (PK)   | $ms-wellness#uid_ULID                           | Partition key will be the User ID.                                                                  |
| sk            | string (SK)   | $actagg_1#datepartition_YYYY-MM-DD#did_DEVICEID | Sort key is the specific date in the users timezone and device id                                   |
| did           | string        | Device ID format                                | Source device ID in format imei_xxxxx or ios_xxxxx or android_yyyy                                  |
| uid           | string        | ULID                                            | User ID of the device holder                                                                        |
| schema        | number        | 1                                               | Version number used to describe the activity schema                                                 |
| steps         | ?number       | 123                                             | Steps                                                                                               |
| bpmAvg        | ?number       | 85                                              | Average BPM                                                                                         |
| bpmMin        | ?number       | 85                                              | Min BPM                                                                                             |
| bpmMax        | ?number       | 85                                              | Max BPM                                                                                             |
| bpmCount      | ?number       | 10                                              | Count for the average                                                                               |
| datePartition | string        | YYYY-MM-DD                                      | Date based partitioning in users time zone                                                          |
| createdAt     | number        | 1747398896789                                   | UTC Unix Epoch timestamp in ms of when this entry was first created.                                |
| updatedAt     | number        | 1747398896789                                   | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                 |
| expiresAt     | number? (TTL) | 1745801921                                      | UTC Unix Epoch timestamp in ms of when this item should expire. Default is 30 days time if not set. |
| \_\_edb_e\_\_ | string        | ACTAGG                                          | Entity Type used by ElectroDb                                                                       |
| \_\_edb_v\_\_ | string        | 1                                               | Entity Version used by ElectroDb                                                                    |

### Sample Object

```json
{
    "pk": "$ms-wellness#uid_01jt2fajc1q9jkp913rhjhxx4k",
    "sk": "$actagg_1#datepartition_2025-01-20#did_imei_353826089771902",
    "did": "imei_353826089771902",
    "uid": "01JT2FAJC1Q9JKP913RHJHXX4K",
    "schema": 1,
    "steps": 15412,
    "bpmAvg": 85,
    "bpmMin": 85,
    "bpmMax": 85,
    "datePartition": "2025-01-20",
    "createdAt": 1746580479503,
    "updatedAt": 1746580479503,
    "expiresAt": 1746580479503,
    "__edb_e__": "ACTAGG",
    "__edb_v__": "1"
}
```

Approximate Item Size: 0.5 KB
