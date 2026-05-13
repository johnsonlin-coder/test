## Entity: Delegation

Stores information about user delegations.

ElectroDB Entity ID: deleg

### Patterns

Should support the following access patterns:

| Access Patterns           | Table/GSI | Operation  | Key Condition                                               | Filter | Notes |
| ------------------------- | --------- | ---------- | ----------------------------------------------------------- | ------ | ----- |
| Get delegates for a user  | Table     | Query      | PK: $ms-graph#uid_ULID<br>SK: begins with $deleg_1          | -      | -     |
| Get delegators for a user | GSI1      | Query      | PK: $ms-graph#delegate_uid_ULID<br>SK: begins with $deleg_1 | -      | -     |
| Update users delegates    | Table     | UpdateItem | PK: $ms-graph#uid_ULID<br>SK: $deleg_1#delegate_uid_ULID    | -      | -     |

### Schema

| field         | type            | format                      | Description                                                          |
| ------------- | --------------- | --------------------------- | -------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-graph#uid_ULID          | Partition key will be the unique User ID.                            |
| sk            | string (SK)     | $deleg_1#delegate_uid_ULID  | Sort key is just the id of the delegate                              |
| gsi1pk        | string (GSI1PK) | $ms-graph#delegate_uid_ULID | GSI1 Partition key will be the delegates id                          |
| gsi1sk        | string (GSI1SK) | $deleg_1#uid_ULID           | Sort key is the delegator id                                         |
| uid           | string          | ULID                        | The user delegating control                                          |
| delegate      | string          | uid_ULID or rgid_ULID       | The user or group to whom control is delegated                       |
| createdAt     | number          | 1747398896789               | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| createdBy     | string          | principalResourceString     | The principal that created the record.                               |
| updatedAt     | ?number         | 1747398896789               | UTC Unix Epoch timestamp in ms of when this entry was last updated.  |
| updatedBy     | ?string         | principalResourceString     | The principal that last updated the record.                          |
| \_\_edb_e\_\_ | string          | DELEG                       | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_ | string          | 1                           | Entity Version used by ElectroDb                                     |

### Sample Object

```json
{
 "pk": "$ms-graph#uid_01ka7m5h7t04zgrvweggm7gta7",
 "sk": "$deleg_1#delegate_uid_01k6262ap8711kbwzccka1s3we",
 "createdAt": 1763340108604,
 "createdBy": "uid:01K6262AP8711KBWZCCKA1S3WE",
 "delegate": "uid_01K6262AP8711KBWZCCKA1S3WE",
 "gsi1pk": "$ms-graph#delegate_uid_01k6262ap8711kbwzccka1s3we",
 "gsi1sk": "$deleg_1#uid_01ka7m5h7t04zgrvweggm7gta7",
 "uid": "01KA7M5H7T04ZGRVWEGGM7GTA7",
 "__edb_e__": "DELEG",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.7 KB
