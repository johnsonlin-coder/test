## Entity: Location

Records locations positioning events at a point in time per device. Generally stored in 15 min granularity

ElectroDB Entity ID: loc

### Patterns

Should support the following access patterns:

| Access Patterns                           | Table/GSI | Operation | Key Condition                                                                                     | Filter | Notes |
| ----------------------------------------- | --------- | --------- | ------------------------------------------------------------------------------------------------- | ------ | ----- |
| Get device most recent location           | GSI1      | Query     | PK: $ms-location#uid_ULID#did_DEVICEID<br>SK: between $loc_1#createdat_XX and $loc_1#createdat_XX | -      | -     |
| Get user locations for a given date range | Table     | Query     | PK: $ms-location#uid_ULID<br>SK: between $loc_1#createdat_XX and $loc_1#createdat_XX              | -      | -     |
| Record User 15m Location                  | Table     | PutItem   | PK: $ms-location#uid_ULID<br>SK: $loc_1#createdat_TIMESTAMP#did_ULID                              | -      | -     |

### Schema

| field         | type            | format                                  | Description                                                                                        |
| ------------- | --------------- | --------------------------------------- | -------------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-location#uid_ULID                   | Partition key will be whether this is a current location and the users id                          |
| sk            | string (SK)     | $loc_1#createdat_TIMESTAMP#did_DEVICEID | Sort key is the created event time (null for most recent) and and Device ID (null for most recent) |
| gsi1pk        | string (GSI1PK) | $ms-location#uid_ULID#did_DEVICEID      | Partition key will be the user id and device id                                                    |
| gsi1sk        | string (GSI1SK) | $loc_1#createdat_TIMESTAMP              | Sort key is the created event time (null for most recent) and and Device ID (null for most recent) |
| did           | string          | Device ID format                        | Source device ID in format imei_xxxxx or ios_xxxxx or android_yyyy                                 |
| uid           | string          | ULID                                    | User ID of the device holder                                                                       |
| lat           | number          | 123.000000                              | Latitude                                                                                           |
| lng           | number          | 123.000000                              | Longitude                                                                                          |
| alt           | number          | 120.5                                   | Altitude (meters above sea level)                                                                  |
| acc           | number          | 20                                      | Accuracy percentage                                                                                |
| source        | number          | 1,2,3                                   | 1: GPS, 2: GeoApi, 3: Cache                                                                        |
| trigger       | number          | 1,2,3                                   | 1: Device Heart Beat, 2: Manual Request, 3: Server Request                                         |
| cells         | number[]        | [123,444]                               | List of nearby celltowers. Default []                                                              |
| macs          | string[]        | ['aa:ddd:fff']                          | List of nearby MACIDS. Default []                                                                  |
| schema        | number          | 1                                       | Version number used to describe the location schema                                                |
| createdAt     | number          | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was first created.                               |
| updatedAt     | number          | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                |
| expiresAt     | ?number (TTL)   | 1745801921                              | UTC Unix Epoch timestamp in s of when this item should expire. Default is 30 days.                 |
| \_\_edb_e\_\_ | string          | LOC                                     | Entity Type used by ElectroDb                                                                      |
| \_\_edb_v\_\_ | string          | 1                                       | Entity Version used by ElectroDb                                                                   |

### Sample Object Historical

```json
{
    "pk": "$ms-location#uid_01jt2fajc1q9jkp913rhjhxx4k",
    "sk": "$loc_1#createdat_1746580479503#did_imei_353826089771902",
    "gsi1pk": "$ms-location#uid_01jt2fajc1q9jkp913rhjhxx4k#did_imei_353826089771902",
    "gsi1sk": "$loc_1#createdat_1746580479503",
    "did": "imei_353826089771902",
    "uid": "01JT2FAJC1Q9JKP913RHJHXX4K",
    "lat": 40.595805,
    "lng": -75.494296,
    "alt": 5,
    "acc": 10.5,
    "source": 2,
    "trigger": 1,
    "cells": [213, 12313, 132131, 51321],
    "macs": [
        "AE-D8-65-B5-46-66",
        "AE-D8-65-B5-46-66",
        "AE-D8-65-B5-46-66",
        "AE-D8-65-B5-46-66",
        "AE-D8-65-B5-46-66",
        "AE-D8-65-B5-46-66"
    ],
    "schema": 1,
    "createdAt": 1746580479503,
    "updatedAt": 1746580479503,
    "expiresAt": 1746580479,
    "__edb_e__": "LOC",
    "__edb_v__": "1"
}
```

Approximate Item size: 0.65 KB
