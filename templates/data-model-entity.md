## Entity: ITEM

TODO

### Todo: <!--TODO: to action -->

[ ] To complete schema below
[ ] To complete Access Patterns below

### Patterns

Should support the following access patterns:

| Access Patterns | Table/GSI | Operation | Key Condition                       | Filter | Notes |
| --------------- | --------- | --------- | ----------------------------------- | ------ | ----- |
| xxx             | Table     | GetItem   | ms-auth#target_ULID<br>SK: eid_ULID | -      | -     |

### Schema

| field     | type            | format                   | Description                                                                                                |
| --------- | --------------- | ------------------------ | ---------------------------------------------------------------------------------------------------------- |
| pk        | string (PK)     | ms-audit#user\_**ULID**  | Partition key will be the affected or acting entity. e.g. user impacted, user who acted or group acted on. |
| sk        | string (SK)     | eid\_**ULID**            | Sort key is the sortable unique event ULID                                                                 |
| gsi1pk    | string (GSI1PK) | ms-audit#group\_**ULID** | Partition key will be the ultimate parent of the affected entity. e.g. family or org                       |
| gsi1sk    | string (GSI1SK) | eid\_**ULID**            | Sort key is the sortable unique event ULID and the target URI minus the parent entity.                     |
| type      | string          | EVENT                    | Date Type                                                                                                  |
| createdAt | number? (TTL)   | 1745801921               | UTC Unix Epoch timestamp in ms of when item was created.                                                   |
| createdAt | number? (TTL)   | 1745801921               | UTC Unix Epoch timestamp in ms of when item was last updated.                                              |
| expiresAt | number? (TTL)   | 1745801921               | UTC Unix Epoch timestamp in seconds of when this log should expire. Default is XXX days time if not set.   |

### Sample Object

```json
{
  "pk": "ms-audit#user_01JT2FAJC1Q9JKP913RHJHXX4K",
  "sk": "eid_01JT2MXRR1N282PFXB0EDJS34A",
  "gsi1pk": "ms-audit#group_01JT2N4W66TYJQ6ASHZW233XSR",
  "gsi1sk": "eid_01JT2MXRR1N282PFXB0EDJS34A",
  "createdAt": 1746580479503,
  "type": "EVENT",
  "expiresAt": 1746580479503
}
```

Approximate Item Size: 0.773 KB
