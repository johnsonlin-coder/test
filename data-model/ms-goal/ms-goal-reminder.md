## Entity: Reminder

Stores reminder configurations

ElectroDB Entity ID: reminder

### Patterns

Should support the following access patterns:

| Access Patterns                      | Table/GSI | Operation  | Key Condition                                                     | Filter | Notes |
| ------------------------------------ | --------- | ---------- | ----------------------------------------------------------------- | ------ | ----- |
| Update reminder                      | Table     | UpdateItem | PK: $ms-goal#rid_ULID<br>SK: $reminder_1                          | -      | -     |
| Get all reminders for a group        | GSI1      | Query      | PK: $ms-goal#gid_ULID<br>SK: begins with $reminder_1              | -      | -     |
| Get all future reminders for a group | GSI1      | Query      | PK: $ms-goal#gid_ULID<br>SK: greater than $reminder_1#enddate_NOW | -      | -     |

### Schema

| field         | type            | format                                      | Description                                                                                           |
| ------------- | --------------- | ------------------------------------------- | ----------------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-goal#gid_ULID                           | Partition key will be the root parent group.                                                          |
| sk            | string (SK)     | $reminder_1#rid_ULID                                 | Sort key is the unique reminder ULID                                                                  |
| gsi1pk        | string (GSI1PK) | $ms-goal#gid_ULID                           | Partition key will be the URI of the owner group                                                      |
| gsi1sk        | string (GSI1SK) | $reminder_1#enddate_NOW#rid_ULID | Sort key is the end date and reminder ULID.                                                           |
| rid           | string          | ULID                                        | Unique ID for reminder                                                                                |
| gid           | string          | ULID                                        | Unique ID for group that owns this reminder                                                           |
| recipients    | ?string[]       | ['ULID']                                    | OPTIONAL list of recipients in the group who should receive the reminder                              |
| name          | string          | Name                                        | User friendly name for the reminder                                                                   |
| time          | string          | HH:mm                                       | Local time for the Alarm                                                                              |
| days          | ?number[]       | [0,1,2]                                     | Days the mode is enabled on repeat. 0 = Sun. Not reqd if date set.                                    |
| date          | ?string         | YYYY-MM-DD                                  | Date of mode. Not reqd if days set.                                                                   |
| enabled       | boolean         | false                                       | Whether alarm is currently active                                                                     |
| createdAt     | number          | 1747398896789                               | UTC Unix Epoch timestamp in ms of when this entry was first created.                                  |
| endDate       | number          | 1747398896                                  | UTC Unix Epoch timestamp in s of when this reminder ends. Set to 2099-12-31 23:59:59 for recurrances. |
| createdBy     | string          | principalResourceString                     | ID of the user or system who created the subscription                                                 |
| updatedAt     | ?number         | 1747398896789                               | UTC Unix Epoch timestamp in ms of when this entry was updated.                                        |
| updatedBy     | ?string         | principalResourceString                     | ID of the user or system who cancelled the subscription                                               |
| expiresAt     | ?number (TTL)   | 1745801921                                  | UTC Unix Epoch timestamp in s of when this item should expire. Default is date (if set) + 60 days.    |
| \_\_edb_e\_\_ | string          | REMINDER                                    | Entity Type used by ElectroDb                                                                         |
| \_\_edb_v\_\_ | string          | 1                                           | Entity Version used by ElectroDb                                                                      |

### Sample Object

```json
{
 "pk": "$ms-goal#gid_",
 "sk": "$reminder_1#rid_01c24b7fq1663w2p11xj293p0y",
 "createdAt": 1514121969000,
 "createdBy": "system",
 "days": [
 ],
 "enabled": false,
 "endDate": 4102444799,
 "expiresAt": 1519344000,
 "gsi1pk": "$ms-goal#gid_",
 "gsi1sk": "$reminder_1#enddate_4102444799#rid_01c24b7fq1663w2p11xj293p0y",
 "name": "Wake Up",
 "recipients": [
  "01C1J5GF8NESFH2DGNT9640AYV"
 ],
 "rid": "01C24B7FQ1663W2P11XJ293P0Y",
 "time": "07:00",
 "updatedAt": 1548677760000,
 "updatedBy": "system",
 "__edb_e__": "REMINDER",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.76 KB
