## Entity: Control Profile

Specifies Spacetalk global settings for device types

ElectroDB Entity ID: ctrlprof

### Patterns

Should support the following access patterns:

| Access Patterns                | Table/GSI | Operation  | Key Condition                                                               | Filter | Notes |
| ------------------------------ | --------- | ---------- | --------------------------------------------------------------------------- | ------ | ----- |
| Get control profile            | Table     | GetITem    | PK: $ms-device#ctpid_ULID<br>SK: $ctrlprof_1                                | -      | -     |
| List control profiles by model | GSI1      | Query      | PK: $ms-device#modelid_MODELID<br>SK: begins with $ctrlprof_1#isactive_TRUE | -      | -     |
| Update control profile         | Table     | UpdateItem | PK: $ms-device#ctpid_ULID<br>SK: $ctrlprof_1                                | -      | -     |

### Schema

| field                | type            | format                     | Description                                                          |
| -------------------- | --------------- | -------------------------- | -------------------------------------------------------------------- |
| pk                   | string (PK)     | $ms-device#ctpid_ULID      | Partition key will be control profile id.                            |
| sk                   | string (SK)     | $ctrlprof_1                | Sort key is the type                                                 |
| gsi1pk               | string (GSI1PK) | $ms-device#modelid_MODELID | Partition key will be the model id                                   |
| gsi1sk               | string (GSI1SK) | $ctrlprof_1#isactive_TRUE  | Sort key is the type and profile id                                  |
| ctpid                | string          | ULID                       | Unique control profile ULID                                          |
| modelId              | string          | DeviceModel                | Model identifier (Spacetalk Watch Models Only)                       |
| name                 | string          | Name                       | User Friendly Name                                                   |
| description          | ?string         | Description                | Optional description of the control profile                          |
| maxFirmware          | string          | VERSION                    | Maximum version                                                      |
| pairingPromo         | ?string         | code                       | Promo to apply on first pairing                                      |
| network              | ?string         | networkId                  | ID of network for locking and promos                                 |
| networkLocked        | boolean         | false                      | Whether device is network locked                                     |
| requiresSubscription | boolean         | true                       | Whether device can pair with or without a paid subscription          |
| isActive             | boolean         | true                       | Whether the profile can still be assigned                            |
| demoVideos           | ?DemoVideo[]    | Array                      | Optional array of demo videos associated with this profile            |
| createdAt            | number          | 1747398896789              | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| createdBy            | string          | principalResourceString    | The principal that created the record.                               |
| updatedAt            | ?number         | 1747398896789              | UTC Unix Epoch timestamp in ms of when this entry was last updated.  |
| updatedBy            | ?string         | principalResourceString    | The principal that last updated the record.                          |
| \_\_edb_e\_\_        | string          | CTRLPROF                   | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_        | string          | 1                          | Entity Version used by ElectroDb                                     |

Pairing promos one of:

- unlimited-with-network-sim
- 12-month-with-network-sim
- spacetalk-mobile

### DemoVideo Structure

The `demoVideos` field is an optional array of demo video objects. Each demo video object has the following structure:

| field     | type    | Description                                    |
| --------- | ------- | ---------------------------------------------- |
| name      | string  | Name of the demo video                         |
| size      | number  | Size of the video file in bytes (non-negative) |
| url       | string  | URL to access the demo video (non-empty)       |
| isDeleted | boolean | Whether the demo video has been deleted        |

### Sample Object

```json
{
 "pk": "$ms-device#ctpid_017frgr646hn3etnqvv0xkwcx5",
 "sk": "$ctrlprof_1",
 "gsi1pk": "$ms-device#modelid_if_w525C",
 "gsi1sk": "$ctrlprof_1#isactive_TRUE",
 "createdAt": 1356998400000,
 "createdBy": "system",
 "ctpid": "017FRGR646HN3ETNQVV0XKWCX5",
 "isActive": true,
 "maxFirmware": "20230824",
 "modelId": "IF_W525C",
 "name": "Default Kids Vodafone",
 "description": "Control profile for default kids Vodafone devices",
 "network": "spacetalk-mobile",
 "networkLocked": false,
 "pairingPromo": "0",
 "requiresSubscription": true,
 "demoVideos": [
   {
     "name": "Getting Started",
     "size": 5242880,
     "url": "https://example.com/videos/getting-started.mp4",
     "isDeleted": false
   }
 ],
 "updatedAt": 1356998400000,
 "updatedBy": "system",
 "__edb_e__": "CTRLPROF",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.8 KB
