## Entity: Video Call Log

Records information about video calls.
Logs are denormalised so an entries will exists for the user who started the call, and the user who received it.

ElectroDB Entity ID: vidcall

### Patterns

Should support the following access patterns:

| Access Patterns                       | Table/GSI | Operation  | Key Condition                                                                       | Filter | Notes |
| ------------------------------------- | --------- | ---------- | ----------------------------------------------------------------------------------- | ------ | ----- |
| Get calls for a given user in period  | GSI1      | Query      | PK: $ms-comms#uid_ULID<br/>SK: between $call_1#vidcall_1 and $vidcall_1#vcid_xxx    | -      | -     |
| Get call for a user                   | GSI1      | Query      | PK: $ms-comms#uid_ULID<br/>SK: $vidcall_1#vcid_ULID                                 | -      | -     |
| Get calls for a given group in period | GSI2      | Query      | PK: $ms-comms#rgid_ULID<br/>SK: between $vidcall_1#cid_ULID and $vidcall_1#cid_ULID | -      | -     |
| Update call details                   | Table     | UpdateItem | PK: $ms-comms#vcid_ULID<br/>SK: $vidcall_1#uid_ULID                                 | -      | -     |

### Schema

| field         | type            | format                             | Description                                                                        |
| ------------- | --------------- | ---------------------------------- | ---------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-comms#vcid_ULID                | Partition key will be the video call id                                            |
| sk            | string (SK)     | $vidcall_1#uid_ULID                | Sort key is the user ID of the participant                                         |
| gsk1pk        | string (GSI1PK) | $ms-comms#uid_ULID                 | Partition key will be the user ID                                                  |
| gsk1sk        | string (GSI1SK) | $vidcall_1#vcid_ULID               | Sort key is the Video Call ID of the participant                                   |
| gsk2pk        | string (GSI2PK) | $ms-comms#rgid_ULID                | Partition key will be the root group ID                                            |
| gsk2sk        | string (GSI2SK) | $vidcall_1#vcid_ULID#uid_ULID.     | Sort key is the Video and user ID of the participant                   |
| vcid          | string          | ULID                               | Unique identifier of the call                                                      |
| uid           | string          | ULID                               | User ID to which the call record relates                                           |
| rgid          | ?string         | ULID                               | Root group ID to which the call record relates                                     |
| did           | string          | imei_IMEI                          | Unique identifier of device                                                        |
| participants  | string[]        | [ULID]                             | User IDs to which the call connected with                                          |
| outbound      | boolean         | true                               | Whether the call was out bound or inbound user                                     |
| providerId    | string          | token                              | Twilio provided call id                                                            |
| startTime     | ?number         | 1745801921                         | UTC Unix Epoch timestamp of when the call started                                  |
| endTime       | ?number         | 1745801921                         | UTC Unix Epoch timestamp of when the call ended                                    |
| endStatus     | ?string         | code                               | One of: no-answer, disconnect, others-disconnected                                 |
| createdAt     | number          | 1747398896789                      | UTC Unix Epoch timestamp in ms of when this entry was first created.               |
| expiresAt     | ?number (TTL)   | 1745801921                         | UTC Unix Epoch timestamp in s of when this item should expire. Default is 14 days. |
| updatedAt     | number          | 1747398896789                      | UTC Unix Epoch timestamp in ms of when this entry was last updated.                |
| joinedAt      | ?number         | 1745801921                         | UTC Unix Epoch timestamp of when the user joined the call                          |
| leftAt        | ?number         | 1745801921                         | UTC Unix Epoch timestamp of when the user left the call                            |
| \_\_edb_e\_\_ | string          | VIDCALL                            | Entity Type used by ElectroDb                                                      |
| \_\_edb_v\_\_ | string          | 1                                  | Entity Version used by ElectroDb                                                   |

### Sample Object

```json
{
    "pk": "$ms-comms#vcid_01jwhsm4hjqpsxf85zn6jca4aa",
    "sk": "$vidcall_1#uid_01jwgf3n188dmebyqssp591sg5",
    "gsi1pk": "$ms-comms#uid_01jwgf3n188dmebyqssp591sg5",
    "gsi1sk": "$vidcall_1#vcid_01jwhsm4hjqpsxf85zn6jca4aa",
    "gsi2pk": "$ms-comms#rgid_01jwgf4tv9ahcxkwyn639ddnzb",
    "gsi2sk": "$vidcall_1#vcid_01jwhsm4hjqpsxf85zn6jca4aa#uid_01jwgf3n188dmebyqssp591sg5",
    "vcid": "01JWHSM4HJQPSXF85ZN6JCA4AA",
    "uid": "01JWGF3N188DMEBYQSSP591SG5",
    "rgid": "01JWGF4TV9AHCXKWYN639DDNZB",
    "did": "imei_13216546465516164653113",
    "participants": ["01JWHSQGVFFS5EGRMB31961CCZ"],
    "outbound": true,
    "providerId": "fdfsr322rwfwf23",
    "startTime": 1746580479503,
    "endTime": 1746580479503,
    "endStatus": "disconnect",
    "createdAt": 1746580479503,
    "updatedAt": 1746580479503,
    "expiresAt": 1745801921,
    "joinedAt": 1745801921,
    "leftAt": 1745801921,
    "__edb_e__": "VIDCALL",
    "__edb_v__": "1"
}
```

Approximate Item Size: 0.9 KB
