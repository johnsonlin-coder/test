## Entity: Access Request

Stores information about customer support access requests.

ElectroDB Entity ID: accreq

### Patterns

Should support the following access patterns:

| Access Patterns                          | Table/GSI | Operation  | Key Condition                                                     | Filter | Notes |
| ---------------------------------------- | --------- | ---------- | ----------------------------------------------------------------- | ------ | ----- |
| Get current pending requests             | GSI1      | Query      | PK: $ms-graph#granted_false<br>SK: begins with $accreq_1          | -      | -     |
| Get current pending requests for a user  | GSI1      | Query      | PK: $ms-graph#granted_false<br>SK: begins with $accreq_1#uid_ULID | -      | -     |
| Get current users requests               | Table     | Query      | PK: $ms-graph#uid_ULID<br>SK: begins with $accreq_1               | -      | -     |
| Get current users requests for a profile | Table     | GetItem    | PK: $ms-graph#uid_ULID<br>SK: $accreq_1#requestedprofile_uid_ULID | -      | -     |
| Create Verification                      | Table     | PutItem    | PK: $ms-graph#uid_ULID<br>SK: $accreq_1#requestedprofile_uid_ULID | -      | -     |
| Update Verification                      | Table     | UpdateItem | PK: $ms-graph#uid_ULID<br>SK: $accreq_1#requestedprofile_uid_ULID | -      | -     |

### Schema

| field            | type            | format                                                           | Description                                                                       |
| ---------------- | --------------- | ---------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| pk               | string (PK)     | $ms-graph#uid_ULID                                               | Partition key will be the unique User ID.                                         |
| sk               | string (SK)     | $accreq_1#requestedprofile_uid_ULID                              | Sort key is just the profile requested                                            |
| gsi1pk           | string (GSI1PK) | $ms-graph#granted_false                                          | GSI1 Partition key will be the whether access granted                             |
| gsi1sk           | string (GSI1SK) | $accreq_1#uid_ULID#createdat_TIMESTAMP#requestedprofile_uid_ULID | Sort key is just the user id, created at and profile requested                    |
| uid              | string          | ULID                                                             | The user unique id of the user requesting access                                  |
| requestedProfile | string          | uid_ULID                                                         | The profile they requested access for could be uid\_ or oid\_ or rgid\_           |
| reason           | string          | string                                                           | Reason for the request                                                            |
| approvalType     | string          | TICKET                                                           | The type of the approval                                                          |
| status           | string          | APPROVED                                                         | Whether access has been granted                                                   |
| ticketReference  | string          | 1231223123.                                                      | Reference number of the ticket                                                    |
| verificationCode | ?string         | code                                                             | The verification code to be verified - should be stored hashed                    |
| accessExpiresAt  | ?number         | 1745801921                                                       | When the access granted expires.                                                  |
| requestExpiresAt | ?number         | 1745801921                                                       | When the request expires                                                          |
| approvedBy       | ?string         | uid_ULID                                                         | The manager that approved access                                                  |
| createdAt        | number          | 1747398896789                                                    | UTC Unix Epoch timestamp in ms of when this entry was first created.              |
| updatedAt        | ?number         | 1747398896789                                                    | UTC Unix Epoch timestamp in ms of when this entry was last updated.               |
| expiresAt        | ?number (TTL)   | 1745801921                                                       | UTC Unix Epoch timestamp in s of when this item should expire. Default is 5 days. |
| \_\_edb_e\_\_    | string          | ACCREQ                                                           | Entity Type used by ElectroDb                                                     |
| \_\_edb_v\_\_    | string          | 1                                                                | Entity Version used by ElectroDb                                                  |

### Sample Object

```json
{
 "pk": "$ms-graph#uid_01kbctnjj1gsnm3e9w0mwkmhnc",
 "sk": "$accreq_1#requestedprofile_01k2nwqq9vkjemyqyq53t754hp",
 "gsi1pk": "$ms-graph#status_approved",
 "gsi1sk": "$accreq_1#createdat_1766459652814#uid_01kbctnjj1gsnm3e9w0mwkmhnc#requestedprofile_01k2nwqq9vkjemyqyq53t754hp",
 "accessExpiresAt": 1766546115290,
 "approvalType": "OTP",
 "approvedBy": "01KBCTNJJ1GSNM3E9W0MWKMHNC",
 "createdAt": 1766459652814,
 "expiresAt": 1769051652,
 "reason": "Customer support inquiry 222",
 "requestedProfile": "01K2NWQQ9VKJEMYQYQ53T754HP",
 "requestExpiresAt": 1766460553036,
 "status": "APPROVED",
 "uid": "01KBCTNJJ1GSNM3E9W0MWKMHNC",
 "updatedAt": 1766459715291,
 "verificationCode": "access-request-otp",
 "__edb_e__": "ACCREQ",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.65 KB
