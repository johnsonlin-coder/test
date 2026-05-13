## Entity: Firmware

Persists metadata related to Spacetalk Device Firmware

ElectroDB Entity ID: firmware

### Patterns

Should support the following access patterns:

| Access Patterns        | Table/GSI | Operation  | Key Condition                                                 | Filter | Notes |
| ---------------------- | --------- | ---------- | ------------------------------------------------------------- | ------ | ----- |
| Get firmware by id     | Table     | GetItem    | PK: $ms-device#model_MODELID<br>SK: $firmware_1#vid_VERSIONID | -      | -     |
| List firmware by model | Table     | Query      | PK: $ms-device#model_MODELID<br>SK: begins with $firmware_1   | -      | -     |
| Update firmware        | Table     | UpdateItem | PK: $ms-device#model_MODELID<br>SK: $firmware_1#vid_VERSIONID | -      | -     |

### Schema

| field         | type        | format                   | Description                                                                    |
| ------------- | ----------- | ------------------------ | ------------------------------------------------------------------------------ |
| pk            | string (PK) | $ms-device#model_MODELID | Partition key will be the model type                                           |
| sk            | string (SK) | $firmware_1#vid_ID      | Sort key is the Version ID                                                     |
| modelId       | string      | DeviceModel              | Model identifier (Spacetalk Watch Models Only)                                 |
| vid           | number      | 20250104                 | Version ID                                                                     |
| name          | string      | 1.1.20                   | Version User Friendly Name                                                     |
| upgradePaths  | List[Map]   | [{upgradepath}]          | list of upgrade paths per the below Upgrade Path Detail Schema. Might be empty |
| createdAt     | number      | 1747398896789            | UTC Unix Epoch timestamp in ms of when this entry was first created.           |
| updatedAt     | ?number     | 1747398896789            | UTC Unix Epoch timestamp in ms of when this entry was last updated.            |
| \_\_edb_e\_\_ | string      | FIRMWARE                 | Entity Type used by ElectroDb                                                  |
| \_\_edb_v\_\_ | string      | 1                        | Entity Version used by ElectroDb                                               |

Upgrade Path Detail Schema

| field         | type   | format   | Description                                     |
| ------------- | ------ | -------- | ----------------------------------------------- |
| toVersion     | number | 20230619 | Version that can be upgrades to                 |
| upgradeFile   | string | "path"   | S3 Bucket Key that the firmware is stored under |
| contentLength | number | 50839737 | Content length in bytes                         |
| checksum      | string | "hash"   | checksum value                                  |

### Sample Object

```json
{
  "pk": "$ms-device#model_st3-4g-1",
  "sk": "$firmware_1#vid_20230619",
  "modelId": "ST3-4G-1",
  "vid": 20230619,
  "name": "ST3-4G-1_20230619",
  "upgradePaths": [
    {
      "toVersion": 20250408,
      "upgradeFile": "ms-device/firmware/ST3-4G-1/20230619/20250408.zip",
      "contentLength": 50839737,
      "upgradeFile": "52c7200422879204988454971ac40cef"
    },
    {
      "toVersion": 20240821,
      "upgradeFile": "ms-device/firmware/ST3-4G-1/20230619/20250408.zip",
      "contentLength": 50839737,
      "upgradeFile": "52c7200422879204988454971ac40cef"
    },
    {
      "toVersion": 20230619,
      "upgradeFile": "ms-device/firmware/ST3-4G-1/20230619/20250408.zip",
      "contentLength": 50839737,
      "upgradeFile": "52c7200422879204988454971ac40cef"
    },
    {
      "toVersion": 20240821,
      "upgradeFile": "ms-device/firmware/ST3-4G-1/20230619/20250408.zip",
      "contentLength": 50839737,
      "upgradeFile": "52c7200422879204988454971ac40cef"
    }
  ],
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "FIRMWARE",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.4 KB
