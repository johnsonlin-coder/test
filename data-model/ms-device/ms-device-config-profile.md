## Entity: Config Profile

Stores configurations settings for devices by users, group owners and orgs.

ElectroDB Entity ID: confprof

### Patterns

Should support the following access patterns:

| Access Patterns            | Table/GSI | Operation  | Key Condition                                                         | Filter | Notes |
| -------------------------- | --------- | ---------- | --------------------------------------------------------------------- | ------ | ----- |
| Get config profile         | Table     | GetItem    | PK: $ms-device#cfpid_ULID<br>SK: $confprof_1                          | -      | -     |
| List group config profiles | GSI1      | Query      | PK: $ms-device#rgid_ULID<br>SK: begins with $confprof_1#isactive_TRUE | -      | -     |
| Update config profile      | Table     | UpdateItem | PK: $ms-device#cfpid_ULID<br>SK: $confprof_1                          | -      | -     |

### Schema

| field         | type            | format                    | Description                                                                                  |
| ------------- | --------------- | ------------------------- | -------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-device#cfpid_ULID     | Partition key will be config profile id.                                                     |
| sk            | string (SK)     | $confprof_1               | Sort key is the type                                                                         |
| gsi1pk        | string (GSI1PK) | $ms-device#rgid_ULID      | Partition key will be the group id                                                           |
| gsi1sk        | string (GSI1SK) | $confprof_1#isactive_TRUE | Sort key is the type and profile id                                                          |
| cfpid         | string          | ULID                      | Unique config profile ULID                                                                   |
| rgid          | string          | ULID                      | ID of the ultimate parent group of the affected entity. e.g. family or org                   |
| modelId       | string          | DeviceModel               | Model identifier (Spacetalk Watch Models Only)                                               |
| name          | string          | Name                      | User Friendly Name                                                                           |
| config        | Map             | {config}                  | Refer Device Settings Config schema below. All values will be optional, acting as a template |
| isActive      | boolean         | true                      | Whether the profile can still be assigned                                                    |
| createdAt     | number          | 1747398896789             | UTC Unix Epoch timestamp in ms of when this entry was first created.                         |
| createdBy     | string          | principalResourceString   | The principal that created the record.                                                       |
| updatedAt     | ?number         | 1747398896789             | UTC Unix Epoch timestamp in ms of when this entry was last updated.                          |
| updatedBy     | ?string         | principalResourceString   | The principal that last updated the record.                                                  |
| \_\_edb_e\_\_ | string          | CONFPROF                  | Entity Type used by ElectroDb                                                                |
| \_\_edb_v\_\_ | string          | 1                         | Entity Version used by ElectroDb                                                             |

### Sample Object

```json
{
  "pk": "$ms-device#cfpid_01JW6N2AXY01JP1SKDF2GMXVC3",
  "sk": "$confprof_1",
  "gsi1pk": "$ms-device#rgid_01JWGGMMF25RFCPQCSFFNSW44K",
  "gsi1sk": "$confprof_1#isactive_TRUE#cfpid_01JW6N2AXY01JP1SKDF2GMXVC3",
  "cfpid": "01JW6N2AXY01JP1SKDF2GMXVC3",
  "rgid": "01JWGGMMF25RFCPQCSFFNSW44K",
  "modelId": "ST3-4G-1",
  "name": "Telstra Test",

  "config": {
    // Watch specific Device Settings Config
  },

  "isActive": true,
  "createdAt": 1746580479503,
  "createdBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "__edb_e__": "CONFPROF",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1.5 KB
