## Entity: Link

Links a verified identifier (email, phone number, wearable) to a user account

ElectroDB Entity ID: link

### Patterns

Should support the following access patterns:

| Access Patterns         | Table/GSI | Operation  | Key Condition                                          | Filter | Notes |
| ----------------------- | --------- | ---------- | ------------------------------------------------------ | ------ | ----- |
| Get link by verified id | Table     | GetItem    | PK: $ms-auth#lid_ID<br>SK: $link_1                     | -      | -     |
| Get links by user       | gsi1      | Query      | PK: $ms-auth#uid*ULID<br>SK: begins with $link_1#type* | -      | -     |
| Update link             | Table     | UpdateItem | PK: $ms-auth#lid_ID<br>SK: $link_1                     | -      | -     |
| Delete link             | Table     | DeleteItem | PK: $ms-auth#lid_ID<br>SK: $link_1                     | -      | -     |

### Schema

| field         | type            | format                   | Description                                                          |
| ------------- | --------------- | ------------------------ | -------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-auth#lid_ID          | Partition key will be the linked/verified id                         |
| sk            | string (SK)     | $link_1                  | Sort key is the type                                                 |
| gsi1pk        | string (GSI1PK) | $ms-auth#uid_ULID        | Partition key will be the user id                                    |
| gsi1sk        | string (GSI1SK) | $link_1#type_TYPE#lid_ID | Sort key is the type and linked id                                   |
| lid           | string          | ID                       | The linked/verified identifier (email, phone, wearable id)           |
| uid           | string          | ULID                     | The user ID                                                          |
| did           | ?string         | imei:1312342342          | The device ID if present                                             |
| type          | string          | enum                     | The type of link: email, phoneNumber, wearable, wearable-legacy      |
| createdAt     | number          | 1747398896789            | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| updatedAt     | number          | 1747398896789            | UTC Unix Epoch timestamp in ms of when this entry was last updated.  |
| \_\_edb_e\_\_ | string          | LINK                     | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_ | string          | 1                        | Entity Version used by ElectroDb                                     |

### Link types

- email - links an email address to a user
- phoneNumber - links a phone number to a user
- wearable - links a wearable device to a user
- wearable-legacy - legacy wearable device link

### Sample Object

```json
{
  "pk": "$ms-auth#lid_user@example.com",
  "sk": "$link_1",
  "gsi1pk": "$ms-auth#uid_01k2nwnqdn00fabpx1jvm1d2wy",
  "gsi1sk": "$link_1#type_email#lid_user@example.com",
  "lid": "user@example.com",
  "uid": "01K2NWNQDN00FABPX1JVM1D2WY",
  "type": "email",
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "LINK",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.4 KB
