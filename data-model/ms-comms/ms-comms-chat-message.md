## Entity: Chat Message

Records msg messages sent to users. Messages are denormalised so an entries will exists for the user who sent the message and each user who received a message.

ElectroDB Entity ID: msg

### Patterns

Should support the following access patterns:

| Access Patterns                                                       | Table/GSI | Operation  | Key Condition                                                                                                  | Filter | Notes |
| --------------------------------------------------------------------- | --------- | ---------- | -------------------------------------------------------------------------------------------------------------- | ------ | ----- |
| Get messages for a specific user in a time period                     | Table     | Query      | PK: $ms-comms#uid_ULID<br/>SK: between $msg_1#mid_ULID and $msg_1#mid_ULID                                     | -      | -     |
| Get messages for a specific user with another entity in a time period | GSI1      | Query      | PK: $ms-comms#uid_ULID<br/>SK: between $msg_1#chattype_uid_ULID#mid_ULID and $msg_1#chattype_uid_ULID#mid_ULID | -      | -     |
| Get users most recent chat list                                       | Table     | Query      | PK: $ms-comms#uid_ULID<br/>SK: begins with $msg_1                                                              | -      | -     |
| Create message                                                        | Table     | PutItem    | PK: $ms-comms#uid_ULID<br/>SK: $msg_1#mid_ULID                                                                 | -      | -     |
| Update message details                                                | Table     | UpdateItem | PK: $ms-comms#uid_ULID<br/>SK: $msg_1#mid_ULID                                                                 | -      | -     |

### Schema

| field         | type            | format                            | Description                                                                        |
| ------------- | --------------- | --------------------------------- | ---------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-comms#uid_ULID                | Partition key will be the user id                                                  |
| sk            | string (SK)     | $msg_1#mid_ULID                   | Sort key is the message id                                                         |
| gsk1pk        | string (GSI1PK) | $ms-comms#uid_ULID                | Partition key will be the user ID                                                  |
| gsk1sk        | string (GSI1SK) | $msg_1#chattype_uid_ULID#mid_ULID | Sort key is the other party and message id                                         |
| mid           | string          | ULID                              | Unique identifier of the msg                                                       |
| uid           | string          | ULID                              | User ID to which the message relates                                               |
| outbound      | boolean         | true                              | Whether the message was sent or received                                           |
| chatType      | ?string         | uid_ULID or gid_ULID              | Indicates the type of chat, a group with id, or iaf direct user with id            |
| otherUser     | ?string         | ULID                              | User that sent or (if not a group msg) received the message                        |
| did           | string          | imei_IMEI                         | Source of message. Device id or 'web'                                              |
| message       | ?string         | text                              | Message content                                                                    |
| format        | string          | standard                          | Format of the message                                                              |
| media         | ?string[]       | [path]                            | Paths to media attachments                                                         |
| deliveredAt   | ?number         | 1747398896789                     | UTC Unix Epoch timestamp in ms of when this message was delivered.                 |
| readAt        | ?number         | 1747398896789                     | UTC Unix Epoch timestamp in ms of when this message was read.                      |
| createdAt     | number          | 1747398896789                     | UTC Unix Epoch timestamp in ms of when this entry was first created.               |
| expiresAt     | ?number (TTL)   | 1745801921                        | UTC Unix Epoch timestamp in s of when this item should expire. Default is 60 days. |
| \_\_edb_e\_\_ | string          | MSG                               | Entity Type used by ElectroDb                                                      |
| \_\_edb_v\_\_ | string          | 1                                 | Entity Version used by ElectroDb                                                   |

### Sample Object

```json
{
    "pk": "$ms-comms#uid_01jwgf3n188dmebyqssp591sg5",
    "sk": "$msg_1#mid_01jwhsm4hjqpsxf85zn6jca4aa",
    "gsi1pk": "$ms-comms#uid_01jwgf3n188dmebyqssp591sg5",
    "gsi1sk": "$msg_1#chattype_gid_01jwgf4tv9ahcxkwyn639ddnzb#mid_01jwhsm4hjqpsxf85zn6jca4aa",
    "gsi2pk": "$ms-comms#rgid_01JWGF4TV9AHCXKWYN639DDNZB",
    "gsi2sk": "$msg_1#chattype_gid_01jwgf4tv9ahcxkwyn639ddnzb",
    "mid": "01JWHSM4HJQPSXF85ZN6JCA4AA",
    "uid": "01JWGF3N188DMEBYQSSP591SG5",
    "outbound": true,
    "chatType": "gid_01jwgf4tv9ahcxkwyn639ddnzb",
    "otherUser": "01JWHSQGVFFS5EGRMB31961CCZ",
    "did": "imei_13216546465516164653113",
    "message": "Some big long chat message",
    "format": "standard",
    "media": [
        "ms-comms/chat/attachment/user/ULID/chattype_gid_01JWGF4TV9AHCXKWYN639DDNZB/mid_01JWHSM4HJQPSXF85ZN6JCA4AA_item.png"
    ],
    "deliveredAt": 1746580479503,
    "readAt": 1746580479503,
    "createdAt": 1746580479503,
    "updatedAt": 1746580479503,
    "expiresAt": 1745801921,
    "__edb_e__": "MSG",
    "__edb_v__": "1"
}
```

Approximate Item Size: 0.9 KB
