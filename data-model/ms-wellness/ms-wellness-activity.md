## Entity: Activity

Records activity events at a point in time per device. Generally stored in 60 min granularity

ElectroDB Entity ID: act

### Patterns

Should support the following access patterns:

| Access Patterns                          | Table/GSI | Operation | Key Condition                                                                        | Filter | Notes |
| ---------------------------------------- | --------- | --------- | ------------------------------------------------------------------------------------ | ------ | ----- |
| Get user activity for a given date range | Table     | Query     | PK: $ms-wellness#uid_ULID<br>SK: between $act_1#createdat_XX and $act_1#createdat_XX | -      |       |
| Create User Activity                     | Table     | PutItem   | PK: $ms-wellness#uid_ULID<br>SK: $act_1#createdat_XX                                 | -      | -     |

### Schema

| field         | type          | format                                  | Description                                                                                                          |
| ------------- | ------------- | --------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| pk            | string (PK)   | $ms-wellness#uid_ULID                   | Partition key will be the User ID.                                                                                   |
| sk            | string (SK)   | $act_1#createdat_TIMESTAMP#did_DEVICEID | Sort key is the specific date in the users timezone                                                                  |
| did           | string        | Device ID format                        | Source device ID in format imei_xxxxx or ios_xxxxx or android_yyyy                                                   |
| uid           | string        | ULID                                    | User ID of the device holder                                                                                         |
| schema        | number        | 1                                       | Version number used to describe the activity schema                                                                  |
| steps         | ?number       | 123                                     | Steps                                                                                                                |
| bpmAvg        | ?number       | 85                                      | Average BPM                                                                                                          |
| bpmMin        | ?number       | 85                                      | Min BPM                                                                                                              |
| bpmMax        | ?number       | 85                                      | Max BPM                                                                                                              |
| mood          | ?number       | 0                                       | Mood                                                                                                                 |
| createdAt     | number        | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was first created.                                                 |
| updatedAt     | number        | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                                  |
| expiresAt     | number? (TTL) | 1745801921                              | UTC Unix Epoch timestamp in ms of when this item should expire. Default is 24 hours unless mood is set then 30 days. |
| \_\_edb_e\_\_ | string        | ACT                                     | Entity Type used by ElectroDb                                                                                        |
| \_\_edb_v\_\_ | string        | 1                                       | Entity Version used by ElectroDb                                                                                     |

Mood is one of: 0. Yellow Happy

1. Purple Very Happy
2. Blue Sad
3. Red Angry
4. Teal Cool
5. Red Worried
6. Yellow Laugh
7. Green Sick
8. Yellow Love
9. Blue Sleepy
10. Cyan Crazy
11. Pink Confused

### Sample Object

```json
{
    "pk": "$ms-wellness#act#uid_01jt2fajc1q9jkp913rhjhxx4k",
    "sk": "$act_1#createdat_1746580479503#did_imei_353826089771902",
    "did": "imei_353826089771902",
    "uid": "01JT2FAJC1Q9JKP913RHJHXX4K",
    "schema": 1,
    "steps": 15412,
    "bpmAvg": 85,
    "bpmMin": 85,
    "bpmMax": 85,
    "mood": 0,
    "createdAt": 1746580479503,
    "updatedAt": 1746580479503,
    "expiresAt": 1746580479503,
    "__edb_e__": "ACT",
    "__edb_v__": "1"
}
```

Approximate Item Size: 0.773 KB
