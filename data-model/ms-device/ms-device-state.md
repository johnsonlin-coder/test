## Entity: State

Records current state information for a device

ElectroDB Entity ID: state

### Patterns

Should support the following access patterns:

| Access Patterns                        | Table/GSI | Operation      | Key Condition                                                         | Filter   | Notes |
| -------------------------------------- | --------- | -------------- | --------------------------------------------------------------------- | -------- | ----- |
| List active device state by id         | GSI2      | Query          | PK: $ms-device#did_DEVICEID<br>SK: begins with $state_1#removed_false | -        | -     |
| Get device state by id                 | GSI2      | GetItem        | PK: $ms-device#did_DEVICEID<br>SK: begins with $state_1#removed_false | Limit 1? |       |
| List devices assigned to user          | Table     | Query          | PK: $ms-device#uid_ULID<br>SK: begins with $state_1                   | -        | -     |
| List devices assigned to family or org | GSI1      | Query          | PK: $ms-device#rgid_ULID<br>SK: begins with $state_1                  | -        | -     |
| Create device state                    | Table     | PutItem        | PK: $ms-device#uid_ULID<br>SK: $state_1#did_DEVICEID                  | -        | -     |
| Update device state                    | Table     | UpdateItem     | PK: $ms-device#uid_ULID<br>SK: $state_1#did_DEVICEID                  | -        | -     |
| Update 0-25 device states              | Table     | BatchWriteItem | PK: $ms-device#uid_ULID<br>SK: $state_1#did_DEVICEID                  | -        | -     |
| Delete device state                    | Table     | DeleteItem     | PK: $ms-device#uid_ULID<br>SK: $state_1#did_DEVICEID                  | -        | -     |

## Schema

| field              | type            | format                         | Description                                                                                                                   |
| ------------------ | --------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------- |
| pk                 | string (PK)     | $ms-device#uid_ULID            | Partition key will be the paired user                                                                                         |
| sk                 | string (SK)     | $state_1#gid_ULID#did_DEVICEID | Sort key is the device id                                                                                                     |
| gsi1pk             | string (GSI1PK) | $ms-device#rgid_ULID           | Partition key will be the root group id                                                                                       |
| gsi1sk             | string (GSI1SK) | $state_1#gid_ULID              | Sort key is the group id                                                                                                      |
| gsi2pk             | string (GSI2PK) | $ms-device#did_DEVICEID        | Partition key will be the device id                                                                                           |
| gsi2sk             | string (GSI2SK) | $state_1#removed_false         | Sort key is the removed state.                                                                                                |
| did                | string          | DeviceId                       | Device id in format {deviceIdType}:{uniqueId}                                                                                 |
| uid                | string          | ULID                           | ID of the wearing user if assigned                                                                                            |
| gid                | ?string         | ULID                           | ID of the group to which this device is paired                                                                                |
| imsi               | ?string         | number                         | IMSI of the device's SIM.                                                                                                     |
| rgid               | ?string         | ULID                           | ID of the ultimate parent group of the affected entity. e.g. family or org                                                    |
| disabled           | boolean         | true                           | Whether the watch is disabled.                                                                                                |
| removed            | boolean         | true                           | Whether this watch was removed from the group.                                                                                |
| modelId            | string          | DeviceModel                    | Model identifier (All Types)                                                                                                  |
| configProfile      | ?string         | ULID                           | Determine if the device ues a shared config profile                                                                           |
| customConfig       | Map             | {config}                       | Custom config applied by customConfig. Refer Device Settings Config schema. All values will be optional, acting as a template |
| groupAdminConfig   | Map             | {config}                       | Custom config applied by group admins. Refer Device Settings Config schema. All values will be optional, acting as a template |
| notificationTokens | ?Map            | {tokens}                       | Map containing the notification tokens for the device, only used for smartphone application device states                     |
| power              | ?string         | code                           | One of: 'on', 'off'                                                                                                           |
| charge             | ?boolean        | true                           | Last reported battery charge status.                                                                                          |
| battery            | ?number         | 85.2                           | Last reported battery %                                                                                                       |
| lastStateUpdate    | ?number         | 1747398896789                  | UTC Unix Epoch timestamp in ms of when this device state was last reported.                                                   |
| createdAt          | number          | 1747398896789                  | UTC Unix Epoch timestamp in ms of when this entry was first created.                                                          |
| createdBy          | string          | principalResourceString        | ID of the user or system who created the subscription                                                                         |
| updatedAt          | ?number         | 1747398896789                  | UTC Unix Epoch timestamp in ms of when this entry was updated.                                                                |
| updatedBy          | ?string         | principalResourceString        | ID of the user or system who cancelled the subscription                                                                       |
| \_\_edb_e\_\_      | string          | STATE                          | Entity Type used by ElectroDb                                                                                                 |
| \_\_edb_v\_\_      | string          | 1                              | Entity Version used by ElectroDb                                                                                              |

Notification Tokens Schema

| field    | type    | format | Description                                    |
| -------- | ------- | ------ | ---------------------------------------------- |
| push     | string  | string | The push notification token for the device     |
| location | ?string | string | The location notification token for the device |
| voip     | ?string | string | The voip notification token for the device     |

### Sample Object

```json
{
  "pk": "$ms-device#rgid_01JWJG16SDCBNB68JPEQXHHGRF",
  "sk": "$state_1#gid_01JWJG13GDPHWT3MMQQYNM05FD#did_imei_13216546465516164653113",
  "gsi1pk": "$ms-device#uid_01JWJG0N2127BAS44BJYS51M56",
  "gsi1sk": "$state_1#did_imei_13216546465516164653113",
  "gsi2pk": "$ms-device#did_imei_13216546465516164653113",
  "gsi2sk": "$state_1#removed_false#gid_01JWJG13GDPHWT3MMQQYNM05FD",
  "did": "imei_13216546465516164653113",
  "uid": "01JWJG0N2127BAS44BJYS51M56",
  "gid": "01JWJG13GDPHWT3MMQQYNM05FD",
  "rgid": "01JWJG16SDCBNB68JPEQXHHGRF",
  "disabled": false,
  "removed": false,
  "modelId": "ST3-4G-1",
  "configProfile": "cfpid_01JW6N2AXY01JP1SKDF2GMXVC3",
  "customConfig": {
    // Watch specific Device Settings Config
  },
  "groupAdminConfig": {
    // Watch specific Device Settings Config
  },
  "power": "on",
  "charge": true,
  "battery": 82.5,
  "lastStateUpdate": 1746580479503,
  "createdAt": 1746580479503,
  "createdBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "__edb_e__": "STATE",
  "__edb_v__": "1"
}
```

Approximate Item Size: 2 KB
