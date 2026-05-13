## Entity: Invite

Defines an invitation for a user to join a group. Sets up initial values for their user account and role permissions.

ElectroDB Entity ID: invite

### Patterns

Should support the following access patterns:

| Access Patterns               | Table/GSI | Operation  | Key Condition                                       | Filter | Notes |
| ----------------------------- | --------- | ---------- | --------------------------------------------------- | ------ | ----- |
| List invites for a group      | GSI1      | Query      | PK: $ms-graph#gid_ULID<br>SK: begins with $invite_1 | -      | -     |
| List invites for a root group | GSI2      | Query      | PK: $ms-graph#rgid_ULID<br>SK: $invite_1            | -      | -     |
| Get invite                    | Table     | GetItem    | PK: $ms-graph#inviteid_TOKEN<br>SK: $invite_1       | -      | -     |
| Get invite by code            | GSI3      | Query      | PK: $ms-graph#code_CODE                             | -      | -     |
| Update invite                 | Table     | UpdateItem | PK: $ms-graph#inviteid_TOKEN<br>SK: $invite_1       | -      | -     |
| Create invite                 | Table     | PutItem    | PK: $ms-graph#inviteid_TOKEN<br>SK: $invite_1       | -      | -     |
| Delete invite                 | Table     | DeleteItem | PK: $ms-graph#inviteid_TOKEN<br>SK: $invite_1       | -      | -     |

### Schema

| field         | type            | format                                               | Description                                                                                    |
| ------------- | --------------- | ---------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-graph#inviteid_TOKEN                             | Partition key will be the invite token ID.                                                     |
| sk            | string (SK)     | $invite_1                                            | Sort key is just the group id                                                                  |
| gsi1pk        | string (GSI1PK) | $ms-graph#gid_ULID                                   | GSI1 Partition key will be the group id                                                        |
| gsi1sk        | string (GSI1SK) | $invite_1#inviteid_TOKEN                             | Sort key is just the invite token ID                                                           |
| gsi2pk        | string (GSI2PK) | $ms-graph#rgid_ULID                                  | GSI2 Partition key will be the root group id                                                   |
| gsi2sk        | string (GSI2SK) | $invite_1#gid_ULID#inviteid_TOKEN                    | Sort key is just the group id and Invite Token ID                                              |
| gsi3pk        | string (GSI3PK) | $ms-graph#code_CODE                                  | GSI3 Partition key will be the code                                                            |
| gsi3sk        | string (GSI3SK) | $invite_1#gid_ULID#createdBy_principalResourceString | Sort key is just the group id and ID of the user or system who created the invite              |
| inviteId      | string          | CRYPTO HASHED TOKEN                                  | Unique token but hashed                                                                        |
| code          | ?string         | 6 character code                                     | Unique 6 character code                                                                        |
| firstName     | ?string         | first name                                           | First Name for the user                                                                        |
| lastName      | ?string         | last name                                            | Last Name for the user                                                                         |
| nickName      | ?string         | display name                                         | Display Name for the user e.g. Gran                                                            |
| dob           | ?string         | YYYY-MM-DD                                           | Optional Dob for user if known                                                                 |
| email         | ?string         | example@email.com                                    | Optional email for user if known                                                               |
| phoneNumber   | ?string         | 0412345678                                           | Optional phoneNumber for user if known                                                         |
| gid           | string          | ULID                                                 | The group unique id to where the invite will link this user                                    |
| rgid          | string          | ULID                                                 | Root Group ID of the ultimate root/parent group of this group                                  |
| tenant        | ?string         | AU/EU/US                                             | The groups tenanted region                                                                     |
| role          | string          | code                                                 | Role type to be applied to membership if accepted                                              |
| permissions   | ?string[]       | ["do:x"]                                             | Specific permissions. Possible values will be defined in tech spec.                            |
| createdAt     | number          | 1747398896789                                        | UTC Unix Epoch timestamp in ms of when this entry was first created.                           |
| createdBy     | string          | principalResourceString                              | ID of the user or system who created the subscription                                          |
| updatedAt     | ?number         | 1747398896789                                        | UTC Unix Epoch timestamp in ms of when this entry was updated.                                 |
| updatedBy     | ?string         | principalResourceString                              | ID of the user or system who cancelled the subscription                                        |
| expiresAt     | number? (TTL)   | 1745801921                                           | UTC Unix Epoch timestamp of when this invite should expire. Default is 5 days time if not set. |
| \_\_edb_e\_\_ | string          | INVITE                                               | Entity Type used by ElectroDb                                                                  |
| \_\_edb_v\_\_ | string          | 1                                                    | Entity Version used by ElectroDb                                                               |

Valid Role types are: "member", "admin", "owner"

### Sample Object

```json
{
  "pk": "$ms-graph#inviteid_sdfmdsmfosdjfodijf3r42",
  "sk": "$invite_1",
  "gsi1pk": "$ms-graph#gid_01jwjeafdt0r9cnh2zmv8cv1xe",
  "gsi1sk": "$invite_1#uid_01jw6b927mt1x0gcn50xbcsgvx",
  "gsi2pk": "$ms-graph#rgid_01jwjeamm70p3w75dg2jg7x6as",
  "gsi2sk": "$invite_1#gid_01jwjeafdt0r9cnh2zmv8cv1xe#uid_01jw6b927mt1x0gcn50xbcsgvx",
  "gsi3pk": "$ms-graph#code_01jwj",
  "gsi3sk": "$invite_1#gid_01jwjeafdt0r9cnh2zmv8cv1xe#createdBy_01jwj8p8pag8njc8epdtceph10",
  "inviteId": "sdfmdsmfosdjfodijf3r42",
  "firstName": "sammy",
  "lastName": "bob",
  "nickName": "grandpa Sam",
  "dob": "1972-06-02",
  "gid": "01JWJEAFDT0R9CNH2ZMV8CV1XE",
  "rgid": "01JWJEAMM70P3W75DG2JG7X6AS",
  "tenant":"AU",
  "role": "member",
  "permissions": ["do:x-thing"],
  "createdAt": 1746580479503,
  "createdBy": "user:01JWJ8P8PAG8NJC8EPDTCEPH10",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JWJ8P8PAG8NJC8EPDTCEPH10",
  "expiresAt": 1746580479503,
  "__edb_e__": "INVITE",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.4 KB
