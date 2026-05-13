## Entity: Event

A single Event will be recorded per relevant entity. e.g.:

- If a User X adds User A to group Y
  - Event recorded for Group Y, about User A being added by User X
  - Event recorded for User A, being added to Group Y by User X
  - Event recorded for User X, about adding user A to Group Y

These can have the same eid ULID.

ElectroDB Entity ID: event

### Patterns

Should support the following access patterns:

| Access Patterns                  | Table/GSI | Operation      | Key Condition                                                                  | Filter | Notes |
| -------------------------------- | --------- | -------------- | ------------------------------------------------------------------------------ | ------ | ----- |
| Get x days of events for a user  | Table     | Query          | PK: $ms-audit#uid_ULID<br>SK: between $event_1#eid_ULID and $event_1#eid_ULID  | -      | -     |
| Get x days of events for a group | GSI1      | Query          | PK: $ms-audit#rgid_ULID<br>SK: between $event_1#eid_ULID and $event_1#eid_ULID | -      | -     |
| Create 0-25 events               | Table     | BatchWriteItem | PK: $ms-audit#uid_ULID<br>SK: $event_1#eid_ULIDs                               | -      | -     |

### Schema

| field         | type            | format                     | Description                                                                                                                 |
| ------------- | --------------- | -------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-audit#uid_ULID         | Partition key will be the affected or acting entity. e.g. user impacted, user who acted or group acted on.                  |
| sk            | string (SK)     | $event_1#eid_ULID          | Sort key is the sortable unique event ULID                                                                                  |
| gsi1pk        | string (GSI1PK) | $ms-audit#rgid_ULID        | Partition key will be the ultimate parent of the affected entity. e.g. family or org                                        |
| gsi1sk        | string (GSI1SK) | $event_1#eid_ULID          | Sort key is the sortable unique event ULID and the target URI minus the parent entity.                                      |
| eid           | string          | ULID                       | Unique event ULID                                                                                                           |
| uid           | string          | ULID                       | ID of the user to which this relates or SYSTEM                                                                              |
| rgid          | ?string         | ULID                       | ID of the ultimate parent group of the affected entity. e.g. family or org (Optional)                                       |
| principal     | string          | principalResourceString    | The principal that carried out the action.                                                                                  |
| target        | string          | parentEntityId/../entityId | URI of the target relative to the effective parent entity. e.g.<br>org:**ULID**/group:**ULID**/group:**ULID**/user:**ULID** |
| source        | string          | service-name               | ID of the source service                                                                                                    |
| event         | string          | eventType:subType          | Identifier of the audit event                                                                                               |
| schema        | number          | 1                          | Version number used to describe the data schema                                                                             |
| data          | ?JSON           | {...}                      | Data object with additional audit event data                                                                                |
| ip            | string          | "127.0.0.1"                | Calling IP Address                                                                                                          |
| createdAt     | number          | 1747398896789              | UTC Unix Epoch timestamp in ms of when this audit event occurred. Not when it was recorded.                                 |
| expiresAt     | number (TTL)    | 1745801921                 | UTC Unix Epoch timestamp in seconds of when this log should expire. Default is 30 days.                                     |
| \_\_edb_e\_\_ | string          | EVENT                      | Entity Type used by ElectroDb                                                                                               |
| \_\_edb_v\_\_ | string          | 1                          | Entity Version used by ElectroDb                                                                                            |

### Sample Object

```json
{
  "pk": "$ms-audit#uid_01kd2fwh8ps7m1gkw9js098xbt",
  "sk": "$event_1#eid_01kd2fwhc8v70csn7sj6a4hefb",
  "gsi1pk": "$ms-audit#rgid_01kd2ew6yqwzr3jrtbhdknv42v",
  "gsi1sk": "$event_1#eid_01kd2fwhc8v70csn7sj6a4hefb",
  "eid": "01KD2FWHC8V70CSN7SJ6A4HEFB",
  "uid": "01KD2FWH8PS7M1GKW9JS098XBT",
  "rgid": "01KD2EW6YQWZR3JRTBHDKNV42V",
  "principal": "user:01K8SNQA1FVW69948F3NXJCMB1/session:01KD2EMV0CS8FPWXCW0Q9ZWDRW",
  "target": "group:01KD2EW6YQWZR3JRTBHDKNV42V",
  "source": "ms-graph",
  "event": "user:membership_changed",
  "schema": 1,
  "data": {
    "permissionsChanged": true,
    "roleChanged": false,
    "updatedBy": "01K8SNQA1FVW69948F3NXJCMB1"
  },
  "ip": "10.16.8.207",
  "createdAt": 1747398896789,
  "expiresAt": 1750213098,
  "__edb_e__": "EVENT",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.773 KB
