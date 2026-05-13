## Entity: Detections

Records results of detections. Not in scope for Horizon 1

ElectroDB Entity ID: detect

### Patterns

Should support the following access patterns:

| Access Patterns                                       | Table/GSI | Operation | Key Condition                                                                                | Filter | Notes |
| ----------------------------------------------------- | --------- | --------- | -------------------------------------------------------------------------------------------- | ------ | ----- |
| Get User detection results for a time period          | Table     | Query     | PK: $ms-health-ai#uid_ULID<br>SK: between $detect_1#detectid_xxx and $detect_1#detectid_xxx  | -      | -     |
| Get Multiple User detection results for a time period | GSI1      | Query     | PK: $ms-health-ai#rgid_ULID<br>SK: between $detect_1#detectid_xxx and $detect_1#detectid_xxx | -      | -     |
| Get User detection results with a risk                | GSI2      | Query     | PK: $ms-health-ai#uid_ULID<br>SK: greater than $detect_1#risk_1                              | -      | -     |
| Record detection result                               | Table     | PutItem   | PK: $ms-health-ai#uid_ULID<br>SK: $detect_1#detectid_ULID                                    | -      | -     |

### Schema

| field         | type            | format                           | Description                                                          |
| ------------- | --------------- | -------------------------------- | -------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-health-ai#uid_ULID           | Partition key will be the unique User ID.                            |
| sk            | string (SK)     | $detect_1#detectid_ULID          | Sort key is just the detection id                                    |
| gsi1pk        | string (GSI1PK) | $ms-health-ai#rgid_ULID          | GSI1 Partition key will be the users primary email address           |
| gsi1sk        | string (GSI1SK) | $detect_1#detectid_ULID#uid_ULID | Sort key is just the type                                            |
| gsi2pk        | string (GSI2PK) | $ms-health-ai#uid_ULID           | GSI1 Partition key will be the users primary email address           |
| gsi2sk        | string (GSI2SK) | $detect_1#risk_1#detectid_ULID   | Sort key is just the type                                            |
| uid           | string          | ULID                             | The user with the result                                             |
| rgid          | string          | ULID                             | The root group of the user with the result                           |
| detectId      | string          | ULID                             | The unique id for this result                                        |
| risk          | number          | 1                                | Risk indicator                                                       |
| rawData       | map             | {any}                            | input and output data                                                |
| createdAt     | number          | 1747398896789                    | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| \_\_edb_e\_\_ | string          | DETECT                           | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_ | string          | 1                                | Entity Version used by ElectroDb                                     |

### Sample Object

```json
{
  "pk": "$ms-health-ai#uid_01jt2fajc1q9jkp913rhjhxx4k",
  "sk": "$detect_1#detectid_01jwgspj0a03hptdswdssw30b5",
  "gsi1pk": "$ms-health-ai#rgid_01jwgmwsq18d7rawey1s4sthk1",
  "gsi1sk": "$detect_1#detectid_01jwgspj0a03hptdswdssw30b5#uid_01jw6b927mt1x0gcn50xbcsgvx",
  "gsi2pk": "$ms-health-ai#uid_01jw6b927mt1x0gcn50xbcsgvx",
  "gsi2sk": "$detect_1#risk_1#detectid_01jwgspj0a03hptdswdssw30b5",
  "uid": "01JW6B927MT1X0GCN50XBCSGVX",
  "detectId": "01JWGSPJ0A03HPTDSWDSSW30B5",
  "rgid": "01JWGMWSQ18D7RAWEY1S4STHK1",
  "risk": 1,
  "rawData": {
    "input": "ms-health-ai/detections/user/01JW6B927MT1X0GCN50XBCSGVX/detect_01JWGSPJ0A03HPTDSWDSSW30B5/in.csv",
    "output": "ms-health-ai/detections/user/01JW6B927MT1X0GCN50XBCSGVX/detect_01JWGSPJ0A03HPTDSWDSSW30B5/out.csv",
  },
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "DETECT",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.7 KB
