## Entity: Segment Member

Defines segment members. Members of a segment can be a user a group an org or a promo.

ElectroDB Entity ID: segmem

### Patterns

Should support the following access patterns:

| Access Patterns          | Table/GSI | Operation  | Key Condition                                                                  | Filter | Notes |
| ------------------------ | --------- | ---------- | ------------------------------------------------------------------------------ | ------ | ----- |
| Get segments for a user  | GSI1      | Query      | PK: $ms-engagement#segmentmember_user:ULID<br>SK: begins with $segmem_1        | -      | -     |
| Get segments for a group | GSI1      | Query      | PK: $ms-engagement#segmentmember_group:ULID<br>SK: begins with $segmem_1       | -      | -     |
| Get segments for an org  | GSI1      | Query      | PK: $ms-engagement#segmentmember_org:ULID<br>SK: begins with $segmem_1         | -      | -     |
| Get segments for a Promo | GSI1      | Query      | PK: $ms-engagement#segmentmember_promo:ULID<br>SK: begins with $segmem_1       | -      | -     |
| Get users in a segment   | Table     | Query      | PK: $ms-engagement#segment_ID<br>SK: begins with $segmem_1#segmentmember_user  | -      | -     |
| Get groups in a segment  | Table     | Query      | PK: $ms-engagement#segment_ID<br>SK: begins with $segmem_1#segmentmember_group | -      | -     |
| Get orgs in a segment    | Table     | Query      | PK: $ms-engagement#segment_ID<br>SK: begins with $segmem_1#segmentmember_org   | -      | -     |
| Get promos in a segment  | Table     | Query      | PK: $ms-engagement#segment_ID<br>SK: begins with $segmem_1#segmentmember_promo | -      | -     |
| Delete segment Member    | Table     | UpdateItem | PK: $ms-engagement#segment_ID<br>SK: $segmem_1#segmentmember_MEMBER_ID         | -      | -     |
| Create segment Member    | Table     | PutItem    | PK: $ms-engagement#segment_ID<br>SK: $segmem_1#segmentmember_MEMBER_ID         | -      | -     |

### Schema

| field         | type            | format                                | Description                                                                                                |
| ------------- | --------------- | ------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-engagement#segment_ID             | Partition key will be the affected or acting entity. e.g. user impacted, user who acted or group acted on. |
| sk            | string (SK)     | $segmem_1#user:XXX                    | Sort key is the unique member ULID                                                                         |
| gsi1pk        | string (GSI1PK) | $ms-engagement#segmentmember_user:XXX | Partition key will be the member of the segment an org, group, user, promo                                 |
| gsi1sk        | string (GSI1SK) | $segmem_1#segment_ID                  | Sort key is the unique segment ID.                                                                         |
| segment       | string          | some-segment                          | Unique slug for the segment                                                                                |
| segmentMember | string          | entityType:entityId                   | Who this segment applies to user:x or group:a                                                              |
| createdAt     | number          | 1747398896789                         | UTC Unix Epoch timestamp in ms of when this entry was first created.                                       |
| createdBy     | string          | principalResourceString               | ID of the user or system who created the segment member                                                    |
| \_\_edb_e\_\_ | string          | SEGMEM                                | Entity Type used by ElectroDb                                                                              |
| \_\_edb_v\_\_ | string          | 1                                     | Entity Version used by ElectroDb                                                                           |

### Sample Object

```json
{
  "pk": "$ms-engagement#segment_some-label",
  "sk": "$segmem_1#user:01jt2fajc1q9jkp913rhjhxx4k",
  "gsi1pk": "$ms-engagement#segmentmember_user:01jt2fajc1q9jkp913rhjhxx4k",
  "gsi1sk": "$segmem_1#segment_some-label",
  "segment": "some-label",
  "segmentMember": "user:01JT2FAJC1Q9JKP913RHJHXX4K",
  "createdAt": 1746580479503,
  "createdBy": "system/x",
  "__edb_e__": "SEGMEM",
  "__edb_v__": "1"
}
{
  "pk": "$ms-engagement#segment_some-label2",
  "sk": "$segmem_1#user:01jt2fajc1q9jkp913rhjhxx4k",
  "gsi1pk": "$ms-engagement#segmentmember_group:01jt2n4w66tyjq6ashzw233xsr",
  "gsi1sk": "$segmem_1#segment_some-label2",
  "segment": "some-label2",
  "segmentMember": "group:01JT2N4W66TYJQ6ASHZW233XSR",
  "createdAt": 1746580479503,
  "createdBy": "system/x",
  "__edb_e__": "SEGMEM",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.5 KB
