## Entity: Group

Records group profile information

ElectroDB Entity ID: group

### Patterns

Should support the following access patterns:

| Access Patterns                            | Table/GSI | Operation    | Key Condition                                                      | Filter | Notes |
| ------------------------------------------ | --------- | ------------ | ------------------------------------------------------------------ | ------ | ----- |
| List groups owned by user                  | GSI1      | Query        | PK: $ms-graph#ownerid_uid_ULID<br>SK: begins with $group_1         | -      | -     |
| List groups owned by org                   | GSI1      | Query        | PK: $ms-graph#ownerid_oid_ULID<br>SK: begins with $group_1         | -      | -     |
| Get groups under parent group              | GSI2      | Query        | PK: $ms-graph#rgid_ULID<br>SK: begins with $group_1                | -      | -     |
| Get specific sub-groups under parent group | GSI2      | Query        | PK: $ms-graph#rgid_ULID<br>SK: begins with $group_1#sgid_ULID/ULID | -      | -     |
| Get group by id                            | Table     | GetItem      | PK: $ms-graph#gid_ULID<br>SK: $group_1                             | -      | -     |
| Get groups by ids                          | Table     | BatchGetItem | PK: $ms-graph#gid_ULID<br>SK: $group_1                             | -      | -     |
| Update group                               | Table     | UpdateItem   | PK: $ms-graph#gid_ULID<br>SK: $group_1                             | -      | -     |

### Schema

| field         | type            | format                     | Description                                                           |
| ------------- | --------------- | -------------------------- | --------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-graph#gid_ULID         | Partition key will be the unique group ID.                            |
| sk            | string (SK)     | $group_1                   | Sort key is just the type                                             |
| gsi1pk        | string (GSI1PK) | $ms-graph#ownerid_oid_ULID | GSI1 Partition key will be the owner ID                               |
| gsi1sk        | string (GSI1SK) | $group_1                   | Sort key is just the type                                             |
| gsi2pk        | string (GSI2PK) | $ms-graph#rgid_ULID        | GSI2 Partition key will be the root group ID                          |
| gsi2sk        | string (GSI2SK) | $group_1#sgid_ULID/ULID    | Sort key is the sub group path                                        |
| gid           | string          | ULID                       | Unique group Id (ULID based)                                          |
| rgid          | string          | ULID                       | Root Group ID of the ultimate root/parent group of this group         |
| sgid          | string          | GROUPURI                   | full path from root down to the current sub group                     |
| tenant        | string          | AU                         | Tenant of the user                                                    |
| name          | string          | Smith Family               | Group name                                                            |
| description   | string          | Jane                       | Description of the group                                              |
| avatar        | ?string         | /fffff/ffff.png            | Groups image URL                                                      |
| groupType     | string          | code                       | One of: ['family', 'care', 'institution', 'school', 'friend', 'chat'] |
| ownerId       | string          | uid_ULID or oid_ULID       | ID of owning User or Org                                              |
| createdAt     | number          | 1747398896789              | UTC Unix Epoch timestamp in ms of when this entry was first created.  |
| createdBy     | string          | principalResourceString    | ID of the user or system who created the entry                        |
| updatedAt     | ?number         | 1747398896789              | UTC Unix Epoch timestamp in ms of when this entry was updated.        |
| updatedBy     | ?string         | principalResourceString    | ID of the user or system who updated the entry                        |
| \_\_edb_e\_\_ | string          | GROUP                      | Entity Type used by ElectroDb                                         |
| \_\_edb_v\_\_ | string          | 1                          | Entity Version used by ElectroDb                                      |

Group type one of: "family", "care", "institution", "school", "friend", "chat"

### Sample Object

```json
{
 "pk": "$ms-graph#gid_01k43rtzkj9fc528b8t9phw146",
 "sk": "$group_1",
 "gsi1pk": "$ms-graph#ownerid_uid_01k41mq44m8v0ff8a9qp9skrpd",
 "gsi1sk": "$group_1",
 "gsi2pk": "$ms-graph#rgid_01k43rtzkj9fc528b8t9phw146",
 "gsi2sk": "$group_1#sgid_01k43rtzkj9fc528b8t9phw146",
 "createdAt": 1756763998428,
 "createdBy": "uid:01K41MQ44M8V0FF8A9QP9SKRPD",
 "updatedAt": 1756764298428,
 "updatedBy": "uid:01K41MQ44M8V0FF8A9QP9SKRPD",
 "description": "Hhhhh",
 "gid": "01K43RTZKJ9FC528B8T9PHW146",
 "groupType": "family",
 "name": "Hhhhh",
 "ownerId": "uid_01K41MQ44M8V0FF8A9QP9SKRPD",
 "rgid": "01K43RTZKJ9FC528B8T9PHW146",
 "sgid": "01K43RTZKJ9FC528B8T9PHW146",
 "tenant": "AU",
 "__edb_e__": "GROUP",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.87 KB
