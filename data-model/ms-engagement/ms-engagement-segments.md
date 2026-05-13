## Entity: Segment

Defines segments for classifying users and groups

ElectroDB Entity ID: segment

### Patterns

Should support the following access patterns:

| Access Patterns | Table/GSI | Operation  | Key Condition                                    | Filter | Notes |
| --------------- | --------- | ---------- | ------------------------------------------------ | ------ | ----- |
| Get segments    | Table     | Query      | PK: $ms-engagement<br>SK: begins with $segment_1 | -      | -     |
| Update segment  | Table     | UpdateItem | PK: $ms-engagement<br>SK: $segment_1#segment_ID  | -      | -     |
| Create segment  | Table     | PutItem    | PK: $ms-engagement<br>SK: $segment_1#segment_ID  | -      | -     |

### Schema

| field         | type        | format                          | Description                                                          |
| ------------- | ----------- | ------------------------------- | -------------------------------------------------------------------- |
| pk            | string (PK) | $ms-engagement                  | Partition key will be the service name.                              |
| sk            | string (SK) | $segment_1#segment_ID           | Sort key is the unique segment id                                    |
| segment       | string      | some-segment                    | Unique slug for the segment                                          |
| type          | string      | user / group / org              | Indicates if the segment targets groups or users or orgs             |
| description   | ?string     | Some description of the segment | Human readable description of the segment                            |
| createdAt     | number      | 1747398896789                   | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| createdBy     | string      | principalResourceString         | ID of the user or system who created the segment                     |
| updatedAt     | ?number     | 1747398896789                   | UTC Unix Epoch timestamp in ms of when this entry was updated.       |
| updatedBy     | ?string     | principalResourceString         | ID of the user or system who updated the segment                     |
| \_\_edb_e\_\_ | string      | SEGMENT                         | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_ | string      | 1                               | Entity Version used by ElectroDb                                     |

### Sample Object

```json
{
  "pk": "$ms-engagement",
  "sk": "$segment_1#segment_some-label",
  "segment": "some-label",
  "type": "user",
  "description": "This is a description of the segment.",
  "createdAt": 1746580479503,
  "createdBy": "system/x",
  "updatedAt": 1746580479503,
  "updatedBy": "system/x",
  "__edb_e__": "SEGMENT",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.3 KB
