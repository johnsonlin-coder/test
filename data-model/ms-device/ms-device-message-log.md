## Entity: Message Log

Records SMS messages sent to devices that were blocked by configuration

ElectroDB Entity ID: msglog

### Patterns

Should support the following access patterns:

| Access Patterns                           | Table/GSI | Operation | Key Condition                                                  | Filter | Notes |
| ----------------------------------------- | --------- | --------- | -------------------------------------------------------------- | ------ | ----- |
| Get message logs for given device         | Table     | Query     | PK: $ms-device#did_imei:IMEI<br>SK: begins with $msglog_1      | -      | -     |
| Get message logs for all users in a group | GSI1      | Query     | PK: $ms-device#rgid_ULID<br>SK: begins with $msglog_1          | -      | -     |
| Get message logs for a user in a group    | GSI1      | Query     | PK: $ms-device#rgid_ULID<br>SK: begins with $msglog_1#uid_ULID | -      | -     |
| Create message log                        | Table     | PutItem   | PK: $ms-device#did_imei_IMEI<br>SK: $msglog_1#mid_ULID         | -      | -     |
| Get all message logs for a user           | GSI2      | Query     | PK: $ms-device#uid_ULID                                        | -      | -     |

### Schema

| field         | type            | format                      | Description                                                                        |
| ------------- | --------------- | --------------------------- | ---------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-device#did_imei:IMEI    | Partition key will be the Device ID                                                |
| sk            | string (SK)     | $msglog_1#mid_ULID          | Sort key is the message id                                                         |
| gsi1pk        | string (GSI1PK) | $ms-device#rgid_ULID        | Partition key will be the Group ID                                                 |
| gsi1sk        | string (GSI1SK) | $msglog_1#uid_ULID#mid_ULID | Sort key is the IMEI                                                               |
| gsi2pk        | string (GSI2PK) | $ms-device#uid_ULID         | Partition key will be the User ID                                                  |
| gsi2sk        | string (GSI2SK) | $msglog_1                   | Sort key will be the type                                                          |
| mid           | string          | ULID                        | Unique identifier of message                                                       |
| did           | string          | DeviceId                    | Source device ID in format {deviceIdType}:{uniqueId}                               |
| uid           | string          | ULID                        | User ID to which the profile relates                                               |
| rgid          | ?string         | ULID                        | Unique ID for root group for this user                                             |
| message       | string          | text                        | Text or MMS message content                                                        |
| status        | string          | blocked                     | Static indicator : 'blocked'                                                       |
| sender        | string          | +612513216316               | Phone number of sender                                                             |
| recipient     | ?string         | +612513216316               | Phone number of recipient (Optional)                                               |
| createdAt     | number          | 1747398896789               | UTC Unix Epoch timestamp in ms of when this entry was first created.               |
| expiresAt     | ?number (TTL)   | 1745801921                  | UTC Unix Epoch timestamp in s of when this item should expire. Default is 14 days. |
| \_\_edb_e\_\_ | string          | MSGLOG                      | Entity Type used by ElectroDb                                                      |
| \_\_edb_v\_\_ | string          | 1                           | Entity Version used by ElectroDb                                                   |

### Sample Object

```json
{
 "pk": "$ms-device#did_imei:352103261925206",
 "sk": "$msglog_1#mid_01kcdr64xe8y6de74azf5sn0d9",
 "gsi1pk": "$ms-device#rgid_01jwgf4tv9ahcxkwyn639ddnzb",
 "gsi1sk": "$msglog_1#uid_01hqw6cdcsvhw39d7rxqjndr1p#mid_01kcdr64xe8y6de74azf5sn0d9",
 "gsi2pk": "$ms-device#uid_01hqw6cdcsvhw39d7rxqjndr1p",
 "gsi2sk": "$msglog_1",
 "createdAt": 1765693133742,
 "did": "imei:352103261925206",
 "expiresAt": 1766902733,
 "rgid": "01JWGF4TV9AHCXKWYN639DDNZB",
 "message": "You have a new voicemail from +61282719598. Message was left on 14/12/2025 at 05:18 PM. Call 101 to listen.",
 "mid": "01KCDR64XE8Y6DE74AZF5SN0D9",
 "recipient": "imei:352103261925206",
 "sender": "+61282719598",
 "status": "blocked",
 "uid": "01HQW6CDCSVHW39D7RXQJNDR1P",
 "__edb_e__": "MSGLOG",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.6 KB
