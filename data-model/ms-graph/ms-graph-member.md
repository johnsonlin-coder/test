## Entity: Members

Defines the connection between a user and a group

ElectroDB Entity ID: member

### Patterns

Should support the following access patterns:

| Access Patterns              | Table/GSI | Operation  | Key Condition                                                | Filter | Notes |
| ---------------------------- | --------- | ---------- | ------------------------------------------------------------ | ------ | ----- |
| List users group memberships | Table     | Query      | PK: $ms-graph#uid_ULID#uid_ULID<br>SK: begins with $member_1 | -      | -     |
| List members of a group      | GSI1      | Query      | PK: $ms-graph#gid_ULID<br>SK: begins with $member_1          | -      | -     |
| List members of a root group | GSI2      | Query      | PK: $ms-graph#rgid_ULID<br>SK: $member_1                     | -      | -     |
| Get membership               | Table     | GetItem    | PK: $ms-graph#uid_ULID<br>SK: $member_1#gid_ULID             | -      | -     |
| Update membership            | Table     | UpdateItem | PK: $ms-graph#uid_ULID<br>SK: $member_1#gid_ULID             | -      | -     |
| Crete membership             | Table     | PutItem    | PK: $ms-graph#uid_ULID<br>SK: $member_1#gid_ULID             | -      | -     |

### Schema

| field         | type            | format                      | Description                                                          |
| ------------- | --------------- | --------------------------- | -------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-graph#uid_ULID          | Partition key will be the unique User ID.                            |
| sk            | string (SK)     | $member_1#gid_ULID          | Sort key is just the group id                                        |
| gsi1pk        | string (GSI1PK) | $ms-graph#gid_ULID          | GSI1 Partition key will be the group id                              |
| gsi1sk        | string (GSI1SK) | $member_1#uid_ULID          | Sort key is just the user ID                                         |
| gsi2pk        | string (GSI2PK) | $ms-graph#rgid_ULID         | GSI2 Partition key will be the root group id                         |
| gsi2sk        | string (GSI2SK) | $member_1#gid_ULID#uid_ULID | Sort key is just the group id and user ID                            |
| uid           | string          | ULID                        | The user unique id                                                   |
| tenant        | string          | AU/EU/US                    | The users tenanted region                                            |
| gid           | string          | ULID                        | The group unique id                                                  |
| rgid          | string          | ULID                        | Root Group ID of the ultimate root/parent group of this group        |
| role          | string          | code                        | Role type ['member', 'admin', 'owner']                               |
| permissions   | ?List[string]   | ["do:x"]                    | Specific permissions. Possible values will be defined in tech spec.  |
| accepted      | boolean         | true                        | Whether this membership is pending an invite acceptance              |
| acceptedAt    | ?number         | 1747398896789               | UTC Unix Epoch timestamp in ms of when this entry was accepted.      |
| createdAt     | number          | 1747398896789               | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| createdBy     | string          | principalResourceString     | ID of the user or system who created the subscription                |
| updatedAt     | ?number         | 1747398896789               | UTC Unix Epoch timestamp in ms of when this entry was updated.       |
| updatedBy     | ?string         | principalResourceString     | ID of the user or system who cancelled the subscription              |
| \_\_edb_e\_\_ | string          | MEMBER                      | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_ | string          | 1                           | Entity Version used by ElectroDb                                     |

Valid Role types are: "member", "admin", "owner"

### Sample Object

```json
{
  "pk": "$ms-graph#uid_01jw6b927mt1x0gcn50xbcsgvx",
  "sk": "$member_1#gid_01jwjeafdt0r9cnh2zmv8cv1xe",
  "gsi1pk": "$ms-graph#gid_01jwjeafdt0r9cnh2zmv8cv1xe",
  "gsi1sk": "$member_1#uid_01jw6b927mt1x0gcn50xbcsgvx",
  "gsi2pk": "$ms-graph#rgid_01jwjeamm70p3w75dg2jg7x6as",
  "gsi2sk": "$member_1#gid_01jwjeafdt0r9cnh2zmv8cv1xe#uid_01jw6b927mt1x0gcn50xbcsgvx",
  "uid": "01JW6B927MT1X0GCN50XBCSGVX",
  "tenant": "AU",
  "gid": "01JWJEAFDT0R9CNH2ZMV8CV1XE",
  "rgid": "01JWJEAMM70P3W75DG2JG7X6AS",
  "role": "admin",
  "permissions": [
    "data-sharing:location",
    "data-sharing:chat",
    "data-sharing:sos-contact",
    "data-sharing:feeling",
    "data-sharing:exercise"
  ],
  "accepted": true,
  "acceptedAt": 1746580479503,
  "createdAt": 1746580479503,
  "createdBy": "user:01JWJ8P8PAG8NJC8EPDTCEPH10",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JWJ8P8PAG8NJC8EPDTCEPH10",
  "__edb_e__": "MEMBER",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.4 KB
