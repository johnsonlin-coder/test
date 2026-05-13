## Entity: Monitored Users

Persists users linked to a monitoring service

ElectroDB Entity ID: mntrdusr

### Patterns

Should support the following access patterns:

| Access Patterns                                    | Table/GSI | Operation  | Key Condition                                          | Filter | Notes |
| -------------------------------------------------- | --------- | ---------- | ------------------------------------------------------ | ------ | ----- |
| Get all users currently monitored by a service     | Table     | Query      | PK: $ms-care#mid_ULID<br/>SK: begins with $mntrdusr_1  | -      | -     |
| Get a users monitoring services                    | GSI1      | Query      | PK: $ms-care#uid_ULID<br/>SK: begins with $mntrdusr_1  | -      | -     |
| Get all group or subgroup users that are monitored | GSI2      | Query      | PK: $ms-care#rgid_ULID<br/>SK: begins with $mntrdusr_1 | -      | -     |
| Update monitored users                             | Table     | UpdateItem | PK: $ms-care#mid_ULID<br/>SK: $mntrdusr_1#uid_ULID     | -      | -     |

### Schema

| field         | type             | format                        | Description                                                          |
| ------------- | ---------------- | ----------------------------- | -------------------------------------------------------------------- |
| pk            | string (PK)      | $ms-care#mid_ULID             | Partition key will be the monitoring service id                      |
| sk            | string (SK)      | $mntrdusr_1#uid_ULID          | Sort key is the user id                                              |
| gsi1pk        | string (GSI1PK)  | $ms-care#uid_ULID             | Partition key is the user id                                         |
| gsi1sk        | string (GSI1SK)  | $mntrdusr_1#mid_ULID          | Sort key is the monitoring service id                                |
| gsi2pk        | string (GSI2PK)  | $ms-care#rgid_ULID            | Partition key is the user id                                         |
| gsi2sk        | string (GSI2SK)  | $mntrdusr_1#mid_ULID#uid_ULID | Sort key is the monitoring service id                                |
| mid           | string           | ULID                          | Monitoring Service ID                                                |
| uid           | string           | ULID                          | User ID                                                              |
| rgid          | string           | ULID                          | Root Group ID that established the monitoring                        |
| externalId    | ?string          | 12345                         | External ID for third-party monitoring services (e.g., SafetyLink "Dialer code") |
| lastPingUtc   | ?Date            | 2024-01-15T10:30:00.000Z      | UTC timestamp of the last ping sent to the monitoring service        |
| createdAt     | number           | 1747398896789                 | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| updatedAt     | ?number          | 1747398896789                 | UTC Unix Epoch timestamp in ms of when this entry was last updated.  |
| \_\_edb_e\_\_ | string           | EMCNTCTS                      | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_ | string           | 1                             | Entity Version used by ElectroDb                                     |

### Sample Object

```json
{
 "pk": "$ms-care#mid_01k7dzdrjyb9acfx4qfgm5kta4",
 "sk": "$mntrdusr_1#uid_01jjwkpgra9ncxfzvhemcm6maf",
 "createdAt": 1738274456000,
 "externalId": "1234",
 "gsi1pk": "$ms-care#uid_01jjwkpgra9ncxfzvhemcm6maf",
 "gsi1sk": "$mntrdusr_1#mid_01k7dzdrjyb9acfx4qfgm5kta4",
 "gsi2pk": "$ms-care#rgid_",
 "gsi2sk": "$mntrdusr_1#mid_01k7dzdrjyb9acfx4qfgm5kta4#uid_01jjwkpgra9ncxfzvhemcm6maf",
 "gsi3pk": "$ms-care#externalid_1234",
 "gsi3sk": "$mntrdusr_1#uid_01jjwkpgra9ncxfzvhemcm6maf",
 "mid": "01K7DZDRJYB9ACFX4QFGM5KTA4",
 "rgid": "01JJWHT4SF8GZ238B7Z07K8NRJ",
 "uid": "01JJWKPGRA9NCXFZVHEMCM6MAF",
 "updatedAt": 1763188523000,
 "__edb_e__": "MNTRDUSR",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.3 KB
