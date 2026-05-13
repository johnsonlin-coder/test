## Entity: Battery

Persists battery history information

ElectroDB Entity ID: battery

### Patterns

Should support the following access patterns:

| Access Patterns                                      | Table/GSI | Operation | Key Condition                                                                                                                           | Filter             | Notes |
| ---------------------------------------------------- | --------- | --------- | --------------------------------------------------------------------------------------------------------------------------------------- | ------------------ | ----- |
| Get battery status for a device for a time period    | Table     | Query     | PK:$ms-device#did_DEVICEID<br>SK: between $battery_1#createdat_XX and $battery_1#createdat_XX                                           | -                  | -     |
| Get Min battery level for a device in a given period | GSI1      | Query     | PK:$ms-device#did_DEVICEID<br>SK: between $battery_1#datepartition_YYYY-MM-DD#level_100 and $battery_1#datepartition_YYYY-MM-DD#level_0 | Limit 1, Sort Asc  | -     |
| Get Max battery level for a device in a given period | GSI1      | Query     | PK:$ms-device#did_DEVICEID<br>SK: between $battery_1#datepartition_YYYY-MM-DD#level_100 and $battery_1#datepartition_YYYY-MM-DD#level_0 | Limit 1, Sort Desc | -     |
| Create 15 min battery status                         | Table     | PutItem   | PK:$ms-device#did_DEVICEID<br>SK: $battery_1#createdat_XX                                                                               | -                  | -     |
| Get all battery entries for a user                   | GSI2      | Query     | PK:$ms-device#uid_USERID                                                                                                                | -                  | -     |

### Schema

| field         | type            | format                                         | Description                                                                                                       |
| ------------- | --------------- | ---------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-device#did_DEVICEID                        | Partition key will be the device id                                                                               |
| sk            | string (SK)     | $battery_1#createdat_TIMESTAMP                 | Sort key is the created event time                                                                                |
| gsi1pk        | string (GSI1PK) | $ms-device#did_DEVICEID                        | Partition key will be the device id                                                                               |
| gsi1sk        | string (GSI1SK) | $battery_1#datepartition_YYYY-MM-DD#level_80.8 | Sort key is date partition and level                                                                              |
| gsi2pk        | string(GSI2PK)  | $ms-device#uid_USERID                          | Partition key will be the user id                                                                                 |
| gsi2sk        | string(GSI2SK)  | $battery_1                                     | Sort key is the type                                                                                              |
| did           | string          | DeviceId                                       | Source device ID in format {deviceIdType}:{uniqueId}                                                              |
| uid           | string          | ULID                                           | User ID of the current device holder                                                                              |
| level         | number          | 80.5                                           | Battery level %                                                                                                   |
| timestamp     | number          | 1765258007632                                  | Timestamp of this event                                                                                                 |
| charging      | boolean         | true                                           | Battery charging                                                                                                  |
| datePartition | string          | YYYY-MM-DD                                     | Date based partitioning in users time zone                                                                        |
| createdAt     | number          | 1747398896789                                  | UTC Unix Epoch timestamp in ms of when this entry was first created.                                              |
| expiresAt     | ?number (TTL)   | 1745801921                                     | UTC Unix Epoch timestamp in s of when this item should expire. Default is 14 days for watches and 1 day for apps. |
| \_\_edb_e\_\_ | string          | BATTERY                                        | Entity Type used by ElectroDb                                                                                     |
| \_\_edb_v\_\_ | string          | 1                                              | Entity Version used by ElectroDb                                                                                  |

### Sample Object Historical

```json
{
 "pk": "$ms-device#did_imei:352103261846709",
 "sk": "$battery_1#timestamp_1765258007632",
 "gsi1pk": "$ms-device#did_imei:352103261846709",
 "gsi1sk": "$battery_1#datepartition_2025-12-09#level_67",
 "gsi2pk": "$ms-device#uid_01jgmr7md7p2hmz3hd077fx96k",
 "gsi2sk": "$battery_1",
 "charging": true,
 "createdAt": 1765259290965,
 "datePartition": "2025-12-09",
 "did": "imei:352103261846709",
 "expiresAt": 1766468890,
 "level": 67,
 "timestamp": 1765258007632,
 "uid": "01JGMR7MD7P2HMZ3HD077FX96K",
 "__edb_e__": "BATTERY",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.3 KB

