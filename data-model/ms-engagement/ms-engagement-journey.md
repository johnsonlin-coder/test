## Entity: Journey

Used to store date of completion of the last user journey

ElectroDB Entity ID: journey

### Patterns

Should support the following access patterns:

| Access Patterns                              | Table/GSI | Operation  | Key Condition                                                              | Filter | Notes |
| -------------------------------------------- | --------- | ---------- | -------------------------------------------------------------------------- | ------ | ----- |
| Get all journeys completed by user           | GSI1      | Query      | PK: $ms-engagement#uid_ULID<br>SK: less than with $journey_1#updatedat_NOW | -      | -     |
| Get last journey completion for user by type | Table     | GetItem    | PK: $ms-engagement#uid_ULID<br>SK: $journey_1#type_TYPE                    | -      | -     |
| Update journey for User                      | Table     | UpdateItem | PK: $ms-engagement#uid_ULID<br>SK: $journey_1#type_TYPE                    | -      | -     |
| Create journey for User                      | Table     | PutItem    | PK: $ms-engagement#uid_ULID<br>SK: $journey_1#type_TYPE                    | -      | -     |

### Schema

| field         | type            | format                         | Description                                                                  |
| ------------- | --------------- | ------------------------------ | ---------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-engagement#uid_ULID        | Partition key will be the service name                                       |
| sk            | string (SK)     | $journey_1#type_TYPE           | Sort key is the unique Journey Id                                            |
| gsi1pk        | string (GSI1PK) | $ms-engagement#uid_ULID        | Partition key will be the User ID and type                                   |
| gsi1sk        | string (GSI1SK) | $journey_1#updatedat_TIMESTAMP | Sort key is the end date and promo id                                        |
| uid           | string          | ULID                           | Unique ID for the user                                                       |
| type          | string          | Code                           | Journey type code                                                            |
| updatedAt     | number          | 1747398896789                  | UTC Unix Epoch timestamp in ms of when this entry was updated and or created |
| \_\_edb_e\_\_ | string          | SEGMEM                         | Entity Type used by ElectroDb                                                |
| \_\_edb_v\_\_ | string          | 1                              | Entity Version used by ElectroDb                                             |

Valid Journey Types:

- app-onboarding
- mobile-onboarding

### Sample Object

```json
{
  "pk": "$ms-engagement#uid_01jxypfeyykbhp8sv8sj99vgc1",
  "sk": "$journey_1#type_app-onboarding",
  "gsi1pk": "$ms-engagement#uid_01jxypfeyykbhp8sv8sj99vgc1",
  "gsi1sk": "$journey_1#updatedat_1746580479503",
  "uid": "01JXYPFEYYKBHP8SV8SJ99VGC1",
  "type": "app-onboarding",
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "JOURNEY",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.4 KB
