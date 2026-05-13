## Entity: Contacts

Stores information about user contact lists. 

ElectroDB Entity ID: contact

### Patterns

Should support the following access patterns:

| Access Patterns            | Table/GSI | Operation  | Key Condition                                                  | Filter | Notes |
| -------------------------- | --------- | ---------- | -------------------------------------------------------------- | ------ | ----- |
| Get contacts for a group   | Table     | Query      | PK: $ms-graph#ownerid_group:ULID<br>SK: begins with $contact_1 | -      | -     |
| Get contacts for a user    | Table     | Query      | PK: $ms-graph#ownerid_user:ULID<br>SK: begins with $contact_1  | -      | -     |
| Update Contact for a group | Table     | UpdateITem | PK: $ms-graph#ownerid_group:ULID<br>SK: $contact_1#cid_ULID    | -      | -     |
| Update Contact for a user  | Table     | UpdateITem | PK: $ms-graph#ownerid_user:ULID<br>SK: $contact_1#cid_ULID     | -      | -     |
| Get contacts by number     | GSI1      | Query      | PK: $ms-graph#number_NUMBER<br>SK: begins with $contact_1      | -      | -     |
| Get contacts by user id    | GSI2      | Query      | PK: $ms-graph#uid_ULID<br>SK: begins with $contact_1           | -      | -     |

### Schema

| field            | type            | format                       | Description                                                          |
| ---------------- | --------------- | ---------------------------- | -------------------------------------------------------------------- |
| pk               | string (PK)     | $ms-graph#ownerid_group:ULID | Partition key will be the unique owner ID.                           |
| sk               | string (SK)     | $contact_1#cid_ULID          | Sort key is just the contact id                                      |
| gsi1pk           | string (GSI1PK) | $ms-graph#number_NUMBER      | GSI1 Partition key will be the number                                |
| gsi1sk           | string (GSI1SK) | $contact_1#cid_ULID          | Sort key is just the contact id                                      |
| gsi2pk           | string (GSI2PK) | $ms-graph#uid_ULID           | GSI1 Partition key will be the user id                               |
| gsi2sk           | string (GSI2SK) | $contact_1#cid_ULID          | Sort key is just the contact id                                      |
| cid              | string          | ULID                         | The unique contact id                                                |
| ownerId          | string          | user:ULID or group:ULID      | The user id / group id this contact is attached to                   |
| uid              | ?string         | ULID                         | The user id of this contact IF they have a spacetalk user id         |
| isEmergency      | ?boolean        | true                         | Whether this is an emergency contact                                 |
| country          | string          | AU                           | ISO Country code for the contact. Include regex /^[A-Z]{2}$/         |
| number           | string          | +6121354646                  | Contact Phone Number (normalised). Include regex /^\+(1              | [3-9]\d)\d{7,14}$/ |
| displayName      | string          | Jane Smith                   | Contacts preferred name                                              |
| avatar           | ?string         | /fffff/ffff.png              | Contacts profile picture                                             |
| marketingConsent | Set[string]     | ["email-general"]            | Indicators of marketing opt in consent                               |
| contactType      | ?string         | watch-contact                | Indicators of types of contact currently just watch contact          |
| createdAt        | number          | 1747398896789                | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| createdBy        | string          | principalResourceString      | ID of the user or system who created the entry                       |
| updatedAt        | ?number         | 1747398896789                | UTC Unix Epoch timestamp in ms of when this entry was updated.       |
| updatedBy        | ?string         | principalResourceString      | ID of the user or system who updated the entry                       |
| \_\_edb_e\_\_    | string          | CONTACT                      | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_    | string          | 1                            | Entity Version used by ElectroDb                                     |

**Note: If an emergency contact is added/updated/deleted, it should notify the ms-care about the data changes**

### Sample Object

```json
{
  "pk": "$ms-graph#ownerid_group:01jw6b927mt1x0gcn50xbcsgvx",
  "sk": "$contact_1#cid_01jwjb65e6pqzq3k98ewm6mp6d",
  "gsi1pk": "$ms-graph#number_+61494420604",
  "gsi1sk": "$contact_1#cid_01jwjb65e6pqzq3k98ewm6mp6d",
  "gsi2pk": "$ms-graph#uid_01JWJB9S9JV719NBT3J5ACJCT7",
  "gsi2sk": "$contact_1#cid_01jwjb65e6pqzq3k98ewm6mp6d",
  "cid": "01JWJB65E6PQZQ3K98EWM6MP6D",
  "ownerId": "group:01JW6B927MT1X0GCN50XBCSGVX",
  "uid": "01JWJB9S9JV719NBT3J5ACJCT7",
  "isEmergency": true,
  "country":"AU",
  "number": "+61494420604",
  "displayName": "Mum",
  "avatar": "ms-graph/avatar/contacts/group/01JW6B927MT1X0GCN50XBCSGVX/contact/01JWJB65E6PQZQ3K98EWM6MP6D/avatar.png",
  "marketingConsent": ["sms-general", "email-general"],
  "contactType": "watch-contact",
  "createdAt": 1746580479503,
  "createdBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "__edb_e__": "CONTACT",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.74 KB
