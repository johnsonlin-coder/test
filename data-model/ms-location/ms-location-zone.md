## Entity: Zone

Records areas tracks as safe zones or routes

ElectroDB Entity ID: zone

### Patterns

Should support the following access patterns:

| Access Patterns          | Table/GSI | Operation  | Key Condition                                                           | Filter | Notes |
| ------------------------ | --------- | ---------- | ----------------------------------------------------------------------- | ------ | ----- |
| Get all root group zones | GSI1      | Query      | PK: $ms-location#rgid_UID<br>SK: begins with $zone_1                    | -      | -     |
| Get active group zones   | GSI2      | Query      | PK: $ms-location#sgid_GROUPURI<br>SK: begins with $zone_1#isactive_true | -      | -     |
| Get all group zones      | GSI2      | Query      | PK: $ms-location#sgid_GROUPURI<br>SK: begins with $zone_1               | -      | -     |
| Update zone              | Table     | UpdateItem | PK: $ms-location#zid_ULID<br>SK: $zone_1#sgid_ULID                      | -      | -     |
| Get Zone                 | Table     | GetItem    | PK: $ms-location#zid_ULID<br>SK: $zone_1#sgid_ULID                      | -      | -     |

### Schema

| field         | type            | format                              | Description                                                            |
| ------------- | --------------- | ----------------------------------- | ---------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-location#zid_ULID               | Partition key will be zone id.                                         |
| sk            | string (SK)     | $zone_1#sgid_ULID                   | Sort key is group id                                                   |
| gsi1pk        | string (GSI1PK) | $ms-location#rgid_ULID              | Partition key will be the root group                                   |
| gsi1sk        | string (GSI1SK) | $zone_1#isactive_true#zid_ULID      | Sort key is active status + zid                                        |
| gsi2pk        | string (GSI2PK) | $ms-location#sgid_ULID              | Partition key will be the owner group                                  |
| gsi2sk        | string (GSI2SK) | $zone_1#isactive_true#zid_ULID      | Sort key is active status + zid                                        |
| name          | string          | Route to school                     | USer friendly name of the zone                                         |
| zid           | string          | ULID                                | Unique ID for this zone.                                               |
| rgid          | string          | ULID                                | ID of the root group that owns this zone.                              |
| sgid          | string          | GROUPURI                            | URI of group that owns this zone e.g. ULID/ULID/ULID                   |
| type          | number          | 0                                   | 0 = zone, 1 = route, 2 = poly                                          |
| coordinates   | number[]        | [123.000000,12.000,122.000,100.000] | Point map of [lat,lng,lat,lng....] for routes. Only [lat,lng] for zone |
| radius        | ?number         | 2                                   | Radius in meters (buffer around coords).                               |
| distance      | ?number         | 2                                   | distance of the route in meters.                                       |
| icons         | ?string[]       | ["{"end:Office","start:Office"}"]   | string array of icons related to a route or single entry for a place.   |
| isActive      | boolean         | true                                | Whether zone is active or not                                          |
| createdAt     | number          | 1747398896789                       | UTC Unix Epoch timestamp of when this entry was first created.         |
| updatedAt     | number          | 1747398896789                       | UTC Unix Epoch timestamp of when this entry was last updated.          |
| \_\_edb_e\_\_ | string          | ZONE                                | Entity Type used by ElectroDb                                          |
| \_\_edb_v\_\_ | string          | 1                                   | Entity Version used by ElectroDb                                       |

Valid icon values are:
Home, Office, School, Gym, Hospital, Cafe, Park, Library, Family, House, Sport, Shops

### Sample Object

```json
{
  "pk": "$ms-location#zid_01jt2fajc1q9jkp913rhjhxx4k",
  "sk": "$zone_1#sgid_01jt2n4w66tyjq6ashzw233xsr/01jw61pwg641csqvrapxncj6cr/01jw5zq5wk6m9x0wempkh108fq",
  "gsi1pk": "$ms-location#rgid_01jt2n4w66tyjq6ashzw233xsr",
  "gsi1sk": "$zone_1#isactive_true#zid_01jt2fajc1q9jkp913rhjhxx4k",
  "gsi2pk": "$ms-location#sgid_01jt2n4w66tyjq6ashzw233xsr/01jw61pwg641csqvrapxncj6cr/01jw5zq5wk6m9x0wempkh108fq",
  "gsi2sk": "$zone_1#isactive_true#zid_01jt2fajc1q9jkp913rhjhxx4k",
  "name": "Route to school",
  "zid": "01JT2FAJC1Q9JKP913RHJHXX4K",
  "rgid": "01JT2N4W66TYJQ6ASHZW233XSR",
  "sgid": "01JT2N4W66TYJQ6ASHZW233XSR/01JW61PWG641CSQVRAPXNCJ6CR/01JW5ZQ5WK6M9X0WEMPKH108FQ",
  "type": 2,
  "coordinates": [
    123.0, 12.0, 122.0, 100.0, 123.0, 12.0, 122.0, 100.0, 123.0, 12.0, 122.0,
    100.0, 123.0, 12.0, 122.0, 100.0, 123.0, 12.0, 122.0, 100.0
  ],
  "radius": 5.0,
  "distance": 1234,
  "icons": ["family"],
  "isActive": true,
  "createdAt": 1747398896789,
  "updatedAt": 1746580479503,
  "__edb_e__": "ZONE",
  "__edb_v__": "1"
}
```

Approximate Item size: 0.85 KB
