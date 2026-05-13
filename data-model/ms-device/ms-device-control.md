## Entity: Control

Source of truth for Spacetalk devices, the control table should store records for all wearable devices that spacetalk manufactures.

ElectroDB Entity ID: control

### Patterns

Should support the following access patterns:

| Access Patterns                        | Table/GSI | Operation          | Key Condition                                                                       | Filter                      | Notes |
| -------------------------------------- | --------- | ------------------ | ----------------------------------------------------------------------------------- | --------------------------- | ----- |
| Get device control                     | Table     | GetItem            | PK: $ms-device#imei_IMEI<br>SK: $control_1                                          | -                           | -     |
| List devices by model                  | GSI1      | Query              | PK: $ms-device#modelid_MODEL<br>SK: begins with $control_1                          | -                           | -     |
| List active devices by model           | GSI1      | Query              | PK: $ms-device#modelid_MODEL<br>SK: begins with $control_1#isactive_true            | -                           | -     |
| List inactive devices by model         | GSI1      | Query              | PK: $ms-device#modelid_MODEL<br>SK: begins with $control_1#isactive_false           | -                           | -     |
| List devices by Control Profile        | GSI2      | Query              | PK: $ms-device#controlprofile_profile-x<br>SK: begins with $control_1               | -                           | -     |
| List active devices by Control Profile | GSI2      | Query              | PK: $ms-device#controlprofile_profile-x<br>SK: begins with $control_1#isactive_true | -                           | -     |
| Update 0-25 Device controls            | Table     | TransactWriteItems | PK: $ms-device#imei_IMEI<br>SK: $control_1                                          | -                           | -     |
| Create 0-25 Device controls            | Table     | BatchWriteItem     | PK: $ms-device#imei_IMEI<br>SK: $control_1                                          | -                           | -     |
| Update device control                  | Table     | UpdateItem         | PK: $ms-device#imei_IMEI<br>SK: $control_1                                          | -                           | -     |
| Get most recently created control      | GSI1      | UpdateItem         | PK: $ms-device#modelid_MODEL<br>SK:  begins with $control_1                         | limit 1, order by imei desc | -     |

### Schema

| field                   | type            | format                                   | Description                                                                                                            |
| ----------------------- | --------------- | ---------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| pk                      | string (PK)     | $ms-device#imei_IMEI                     | Partition key will be the imei                                                                                         |
| sk                      | string (SK)     | $control_1                               | Sort key is the type                                                                                                   |
| gsk1pk                  | string (GSI1PK) | $ms-device#modelid_MODEL                 | Partition key will be the model                                                                                        |
| gsk1sk                  | string (GSI1SK) | $control_1#isactive_TRUE#imei_IMEI       | Sort key is the IMEI                                                                                                   |
| gsk2pk                  | string (GSI2PK) | $ms-device#controlprofile_CONTROLPROFILE | Partition key will be the model                                                                                        |
| gsk2sk                  | string (GSI2SK) | $control_1#isactive_TRUE#imei_IMEI       | Sort key is the IMEI                                                                                                   |
| imei                    | string          | IMEI                                     | unique identifier                                                                                                      |
| modelId                 | string          | DeviceModel                              | Model identifier (Spacetalk Watch Models Only)                                                                         |
| isActive                | boolean         | true/false                               | Indicates if device has an active status                                                                               |
| status                  | string (Enum)   | code                                     | Status indicator refer status codes below                                                                              |
| controlProfile          | string          | ULID                                     | The control profile that the device is assigned to, the control profile must be of the same DeviceModel as the control |
| stockedDate?            | number          | 1747398896789                            | UTC Unix Epoch timestamp in ms of when the device was received from factory by us                                      |
| issueDate?              | number          | 1747398896789                            | UTC Unix Epoch timestamp in ms of when the device was dispatched from warehouse                                        |
| firmwareVersion?        | string          | 20240503                                 | Current firmware version                                                                                               |
| factoryFirmwareVersion? | string          | 20240503                                 | Factory firmware version                                                                                               |
| factoryPoNumber?        | string          | code                                     | Factory PO Number                                                                                                      |
| createdAt               | number          | 1747398896789                            | UTC Unix Epoch timestamp in ms of when this entry was first created.                                                   |
| createdBy               | string          | principalResourceString                  | The principal that created the record.                                                                                 |
| updatedAt               | ?number         | 1747398896789                            | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                                    |
| updatedBy               | ?string         | principalResourceString                  | The principal that last updated the record.                                                                            |
| \_\_edb_e\_\_           | string          | CONTROL                                  | Entity Type used by ElectroDb                                                                                          |
| \_\_edb_v\_\_           | string          | 1                                        | Entity Version used by ElectroDb                                                                                       |

Possible Status Codes

- generated
- voided
- with-warehouse
- with-courier
- with-retail
- with-customer
- paired
- repair
- blacklisted
- stolen
- lost
- decommissioned

### Sample Object

```json
{
  "pk": "$ms-device#imei_13216546465516164653113",
  "sk": "$control_1#fid_marketing-consent-opt-in",
  "gsi1pk": "$ms-device#modelid_ST3-4G-1_",
  "gsi1sk": "$control_1#isactive_true#imei_13216546465516164653113",
  "gsi2pk": "$ms-device#controlprofile_01k2rryw1gvtd2fp8x415t2bv6",
  "gsi2sk": "$control_1#isactive_true#imei_13216546465516164653113",
  "imei": "13216546465516164653113",
  "modelId": "ST3-4G-1",
  "isActive": true,
  "status": "paired",
  "controlProfile": "01K2RRYW1GVTD2FP8X415T2BV6",
  "stockedDate": 1746580479503,
  "issueDate": 1746580479503,
  "mostRecentFirmwareVersion": "20235050",
  "factoryFirmwareVersion": "20235050",
  "factoryPoNumber": "5564f564fs",
  "createdAt": 1746580479503,
  "createdBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "__edb_e__": "CONTROL",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1 KB
