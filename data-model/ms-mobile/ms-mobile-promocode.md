## Entity: Promo Cpde

Used to store network promo codes related to offer ids. We can extend this in the future if we need to provide promocode for specific user(s). All promocodes will have an expiry so that they are removed automatically from the DB.

ElectroDB Entity ID: promocode

### Patterns

Should support the following access patterns:

| Access Patterns          | Table/GSI | Operation  | Key Condition                                                               | Filter | Notes |
| ------------------------ | --------- | ---------- | --------------------------------------------------------------------------- | ------ | ----- |
| Update Promo Code        | Table     | UpdateItem | PK: $ms-mobile#pid_ULID<br>SK: $promocode_1                                 | -      | -     |
| Get promo codes by offer | GSI1      | Query      | PK: $ms-mobile#ofid_ULID<br>SK: begins with promocode_1#expiresat_TIMESTAMP | -      | -     |
| Get promo codes by user  | GSI2      | Query      | PK: $ms-mobile#uid_ULID<br>SK: begins with promocode_1#expiresat_TIMESTAMP  | -      | -     |

### Schema

| field         | type            | format                                    | Description                                                               |
| ------------- | --------------- | ----------------------------------------- | ------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-mobile#pid_ULID                       | Partition key will be the promo code ID                                   |
| sk            | string (SK)     | $promocode_1                              | No sort key needed here                                                   |
| gsi1pk        | string (GSI1PK) | $ms-mobile#ofid_ULID                      | GSI1 Partition key will be offer ID                                       |
| gsi1sk        | string (GSI1SK) | $promocode_1#expiresat_TIMESTAMP#pid_ULID | Sort key is a combination of timestamp and promo code id                  |
| gsi2pk        | string (GSI2PK) | $ms-mobile#uid_ULID                       | GSI2 Partition key will be user ID                                        |
| gsi2sk        | string (GSI2SK) | $promocode_1#expiresat_TIMESTAMP#pid_ULID | Sort key is a combination of timestamp and promo code id                  |
| code          | string          | promo code                                | Promo Code as provided by the network                                     |
| ofid          | string          | ULID                                      | The offer to which this promo code relates                                |
| providerId    | string          | provider identifier                       | The promo provider id to which this promo code relates                    |
| code          | string          | promo code                                | Promo Code                                                                |
| active        | boolean         | false                                     | If promo code is active or inactive                                       |
| type          | string          | new-upgrade                               | when this is applicable. default: for new and upgrade only                |
| pid           | string          | ULID                                      | ID for the promo code                                                     |
| uid           | ?string         | ULID                                      | If we need to specify promo code for a specific user                      |
| expiresAt     | number          | 1747398896                                | Mandatory UTC Unix Epoch timestamp in s of when this entry should expire. |
| createdAt     | number          | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was first created.      |
| createdBy     | string          | principalResourceString                   | ID of the user or system who created the subscription                     |
| updatedAt     | ?number         | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was updated.            |
| updatedBy     | ?string         | principalResourceString                   | ID of the user or system who cancelled the subscription                   |
| \_\_edb_e\_\_ | string          | PROMOCODE                                 | Entity Type used by ElectroDb                                             |
| \_\_edb_v\_\_ | string          | 1                                         | Entity Version used by ElectroDb                                          |

### Sample Object

```json
{
 "pk": "$ms-mobile#pid_01kc5qaa00pv6t12989t7f5gsb",
 "sk": "$promocode_1",
 "gsi1pk": "$ms-mobile#ofid_01k4ysrzc8hsvzhqp2pkad3zva",
 "gsi1sk": "$promocode_1#expiresat_1739750400#pid_01KC5QAA00PV6T12989T7F5GSB",
 "gsi2pk": "$ms-mobile#uid_",
 "gsi2sk": "$promocode_1#expiresat_1739750400#pid_01KC5QAA00PV6T12989T7F5GSB",
 "active": true,
 "code": "TWDD6M_29",
 "createdAt": 1765423785983,
 "ofId": "01K4YSRZC8HSVZHQP2PKAD3ZVA",
 "pid": "01KC5QAA00PV6T12989T7F5GSB",
 "providerId": "5999",
 "type": "new-upgrade",
 "updatedAt": 1765423785983,
 "__edb_e__": "PROMOCODE",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.8 KB
