## Entity: Feature

Defines information about features available across the Spacetalk Platform

ElectroDB Entity ID: feature

### Patterns

Should support the following access patterns:

| Access Patterns                            | Table/GSI | Operation  | Key Condition                                           | Filter | Notes |
| ------------------------------------------ | --------- | ---------- | ------------------------------------------------------- | ------ | ----- |
| Get Specific Feature config by type and id | Table     | GetItem    | PK: $ms-feature#type_type<br>SK: $feature_1#fid_fid     | -      | -     |
| List All Features by type                  | Table     | Query      | PK: $ms-feature#type_type<br>SK: begins with $feature_1 | -      | -     |
| Update Feature                             | Table     | UpdateItem | PK: $ms-feature#type_type<br>SK: $feature_1#fid_fid     | -      | -     |

### Schema

| field            | type         | format                | Description                                                                                  |
| ---------------- | ------------ | --------------------- | -------------------------------------------------------------------------------------------- |
| pk               | string (PK)  | $ms-feature#type_type | Partition key will be the feature type                                                       |
| sk               | string (SK)  | $feature_1#fid_fid    | Sort key is the Feature ID                                                                   |
| type             | string       | code                  | One of backend, st-watch, mobile-app, web, global                                            |
| fid              | string       | id                    | unique id for the feature                                                                    |
| enabledRegions   | ?Set[string] | ["AU"]                | If set indicates which regions the feature is enabled for. Available ['AU', 'EU', 'US']      |
| enabledCountries | ?Set[string] | ["AU"]                | If set indicates which countries the feature is enabled for. Include regex /^[A-Z]{2}$/      |
| enabledStates    | ?Set[string] | ["NSW", "VIC"]        | If set indicates which states the feature is enabled for                                     |
| enabledSegments  | ?Set[string] | ["young-adults"]      | If set indicates which segments the feature is enabled for                                   |
| enabledPlatforms | ?List[Map]   | [{platform}]          | If set indicates the platform the feature is enabled for refer enabled platform schema below |
| createdAt        | number       | 1747398896789         | UTC Unix Epoch timestamp in ms of when this entry was first created.                         |
| updatedAt        | ?number      | 1747398896789         | UTC Unix Epoch timestamp in ms of when this entry was last updated.                          |
| \_\_edb_e\_\_    | string       | domain                | Entity Type used by ElectroDb                                                                |
| \_\_edb_v\_\_    | string       | 1                     | Entity Version used by ElectroDb                                                             |

Enabled Platform Detail Schema

| field    | type    | format   | Description                                                                                    |
| -------- | ------- | -------- | ---------------------------------------------------------------------------------------------- |
| platform | string  | ios      | Indicates the platform the feature is enabled for, one of adv2, loop, life, kids, ios, android |
| min      | ?string | 20240202 | Minimum version if any                                                                         |

### Sample Object

```json
{
  "pk": "$ms-feature#type_backend",
  "sk": "$feature_1#fid_marketing-consent-opt-in",
  "type": "backend",
  "fid": "marketing-consent-opt-in",
  "enabledRegions": ["AU", "EU"],
  "enabledCountries": ["AU", "IE"],
  "enabledStates": ["NSW", "VIC"],
  "enabledSegments": ["young-adults"],
  "enabledPlatforms": [
    { "platform": "ios", "min": "20240202" },
    { "platform": "web" }
  ],
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "FEATURE",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.5 KB
