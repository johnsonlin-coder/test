## Entity: Session

Persists current user session authentication details

ElectroDB Entity ID: session

### Patterns

Should support the following access patterns:

| Access Patterns       | Table/GSI | Operation  | Key Condition                                       | Filter | Notes |
| --------------------- | --------- | ---------- | --------------------------------------------------- | ------ | ----- |
| Get session by id     | Table     | GetItem    | PK: $ms-auth#sid_ULID<br>SK: $session_1             | -      | -     |
| Get sessions by token | gsi1      | GetItem    | PK: $ms-auth#token_token<br>SK: $session_1          | -      | -     |
| Get sessions by user  | gsi2      | Query      | PK: $ms-auth#uid_ULID<br>SK: begins with $session_1 | -      | -     |
| Update session        | Table     | UpdateItem | PK: $ms-auth#sid_ULID<br>SK: $session_1             | -      | -     |

### Schema

| field         | type            | format               | Description                                                                                 |
| ------------- | --------------- | -------------------- | ------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-auth#sid_ULID    | Partition key will be the session id                                                        |
| sk            | string (SK)     | $session_1           | Sort key is the type                                                                        |
| gsi1pk        | string (GSI1PK) | $ms-auth#token_token | Partition key will be the token                                                             |
| gsi1sk        | string (GSI2SK) | $session_1#sid_ULID  | Sort key is the session id                                                                  |
| gsi2pk        | string (GSI2PK) | $ms-auth#uid_ULID    | Partition key will be the user id                                                           |
| gsi2sk        | string (GSI2SK) | $session_1#sid_ULID  | Sort key is the session id                                                                  |
| sid           | string          | ULID                 | The session ID                                                                              |
| uid           | string          | ULID                 | The user ID                                                                                 |
| token         | string          | token                | The unique session token                                                                    |
| ipAddress     | ?string         | ip                   | The IP address of the device.                                                               |
| userAgent     | ?string         | userAgent            | The user agent information of the device                                                    |
| authMethod    | ?string         | qr                   | The method used for authentication.                                                         |
| createdAt     | number          | 1747398896789        | UTC Unix Epoch timestamp in ms of when this entry was first created.                        |
| updatedAt     | number          | 1747398896789        | UTC Unix Epoch timestamp in ms of when this entry was last updated.                         |
| expiresAt     | ?number (TTL)   | 1745801921           | UTC Unix Epoch timestamp in **Seconds** of when this item should expire. Default is 7 days. |
| \_\_edb_e\_\_ | string          | SESSION              | Entity Type used by ElectroDb                                                               |
| \_\_edb_v\_\_ | string          | 1                    | Entity Version used by ElectroDb                                                            |

Note: While createdAt and updatedAt are stored in milliseconds, expiresAt is stored in seconds to facilitate TTL expiration

### Sample Object

```json
{
 "pk": "$ms-auth#sid_01kd06zgc6ngtzdtdef7ypz0ze",
 "sk": "$session_1",
 "authMethod": "qr",
 "createdAt": 1766312624662,
 "expiresAt": 1766917424,
 "gsi1pk": "$ms-auth#token_xcswy+4tom87xmmawpjqk1b58ihfdkcvq0q5bsu+kzifsxq3rm7/8pnodmg0qn36rkb1vrlktuf3l/ngtsnsfnoembihbfhd65m9fztiptc0yolv2magzg95utpw7vu0",
 "gsi1sk": "$session_1#sid_01kd06zgc6ngtzdtdef7ypz0ze",
 "gsi2pk": "$ms-auth#uid_01kagp1pm1pxza897y5z72g26h",
 "gsi2sk": "$session_1#sid_01kd06zgc6ngtzdtdef7ypz0ze",
 "ipAddress": "13.236.220.204",
 "sid": "01KD06ZGC6NGTZDTDEF7YPZ0ZE",
 "token": "XcsWy+4tom87xMMaWpJqk1b58iHFdKCVQ0Q5BSU+kZIFsXq3RM7/8pnodMg0qN36RKb1VRLKTuF3l/NgtSnsfnOEMBIhbfhD65m9FZTiptC0YoLV2MaGZg95UtPW7Vu0",
 "uid": "01KAGP1PM1PXZA897Y5Z72G26H",
 "updatedAt": 1766312624518,
 "userAgent": "PostmanRuntime/7.51.0",
 "__edb_e__": "SESSION",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.6 KB
