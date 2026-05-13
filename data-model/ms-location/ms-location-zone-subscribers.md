## Entity: Zone Subscriber

Records subscribers for a user. A subscription is an alert configuration for a user that is used to notify other users (aka subscribers) in a zone.

ElectroDB Entity ID: zonesub

### Patterns

Should support the following access patterns:

| Access Patterns                              | Table/GSI | Operation  | Key Condition                                                         | Filter | Notes |
| -------------------------------------------- | --------- | ---------- | --------------------------------------------------------------------- | ------ | ----- |
| Get all subscribers for a user               | Table     | Query      | PK: $ms-location#uid_ULID<br>SK: begins with $zonesub_1               | -      | -     |
| Get template for a zone                      | Table     | Query      | PK: $ms-location#uid_ULID<br>SK: begins with $zonesub_1               | -      | -     |
| Get subscriptions for a subscriber in a zone | GSI1      | Query      | PK: $ms-location#zid_ULID<br>SK: begins with $zonesub_1#subscriberuid |        |       |
| Update subscription(s)                       | Table     | UpdateItem | PK: $ms-location#zid_ULID<br>SK: $zone_1#subscriberuid_ULID           | -      | -     |
| Delete subscription(s)                       | Table     | Delete     | PK: $ms-location#zid_ULID<br>SK: $zone_1#subscriberuid_ULID           | -      | -     |

### Schema

| field           | type            | format                                                | Description                                                                                                                                |
| --------------- | --------------- | ----------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| pk              | string (PK)     | $ms-location#uid_ULID#zid_ULID                        | Partition key will be the grouped by user across zones                                                                                     |
| sk              | string (SK)     | $zonesub_1#subscriberuid_ULID                         | Sort key will be subscriber ULID                                                                                                           |
| gsi1pk          | string (GSI1PK) | $ms-location#hasctivealerts_BOOL                      | Partition key will be on whether active alerts exist                                                                                       |
| gsi1sk          | string (GSI1SK) | $zonesub_1#nextcheck_TIME#subscriberuid_ULID          | Sort key is the next check time,and subscriber id                                                                                          |
| gsi2pk          | string (GSI2PK) | $ms-location#zid_ULID                                 | Partition key will be the zone ULID                                                                                                        |
| gsi2sk          | string (GSI2SK) | $zonesub_1#subscriberuid_ULID                         | Sort key will be subscriber ULID                                                                                                           |
| zid             | string          | ULID                                                  | Unique ID for zone                                                                                                                         |
| uid             | string          | ULID                                                  | Unique ID for user whose location updates are available in the subscription                                                                |
| subscriberuid   | string          | ULID                                                  | Unique ID for the subscriber<br>(Note: set this as `template` to mark this as a template record)                                           |
| alerts          | List[Map]       | [{Alert}]                                             | Alert configuration for the user defined by the subscriber                                                                                 |
| hasActiveAlerts | boolean         | true                                                  | If there are at least one active alert in the list                                                                                         |
| nextCheck       | number          | 1747398896789                                         | UTC Unix Epoch timestamp of the next check of any type. Programmatically Set on each update with the lowest value (if any) from the alerts |
| createdAt       | number          | 1747398896789                                         | UTC Unix Epoch timestamp in ms of when this entry was first created.                                                                       |
| updatedAt       | number          | 1747398896789                                         | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                                                        |
| edb_e           | string          | ZONESUB                                               | Entity Type used by ElectroDb                                                                                                              |
| edb_v           | string          | 1                                                     | Entity Version used by ElectroDb                                                                                                           |

Alerts Schema

| field     | type      | format    | Description                                                                                              |
| --------- | --------- | --------- | -------------------------------------------------------------------------------------------------------- |
| type      | string    | code      | Alert type. One of arrive-success, arrive-fail, leave-success, leave-fail, leave-between, arrive-between |
| enabled   | boolean   | true      | Whether the alert is enabled                                                                             |
| start     | ?string   | hh:mm     | Time for start of between checks                                                                         |
| end       | ?string   | hh:mm     | Time for end of between checks and fail to arrive checks                                                 |
| nextCheck | ?number   | timestamp | UTC Unix Epoch timestamp in ms of when this check next runs. For arrive or leave fail only               |
| alertDays | ?number[] | [0,1,2]   | Days the alert is enabled on repeat. 0 = Sun.                                                            |

### Sample Object

```json
{
    "pk": "$ms-location#uid_01hzy9x2v47k2b4m1bds4ytn2t#zid_01jt2n4w66tyjq6ashzw233xsr",
    "sk": "$zonesub_1#subscriberuid_01jw5zqyhygw1zezm00pnbfnps",
    "gsi1pk": "$ms-location#hasctivealerts_true",
    "gsi1sk": "$zonesub_1#nextcheck_1747398896789#subscriberuid_01jw5zqyhygw1zezm00pnbfnps",
    "gsi2pk": "$ms-location#zid_01jt2n4w66tyjq6ashzw233xsr",
    "gsi2sk": "$zonesub_1#subscriberuid_01jw5zqyhygw1zezm00pnbfnps",
    "zid": "01JT2N4W66TYJQ6ASHZW233XSR",
    "uid": "01HZY9X2V47K2B4M1BDS4YTN2T", // Timmy
    "subscriber_uid": "01JW5ZQYHYGW1ZEZM00PNBFNPS", // Seán
    "alerts": [
        {
            "type": "arrival-success", // notify Seán when Timmy have arrived
            "enabled": true
        },
        {
            "type": "leave-success",
            "enabled": true
        },
        {
            "type": "arrival-fail",
            "enabled": true,
            "end": "12:44",
            "nextCheck": 1747398896789,
            "alertDays": [0, 1, 2, 3, 4, 5]
        }
    ],
    "hasActiveAlerts": true,
    "nextCheck": 1747398896789,
    "createdAt": 1747398896789,
    "updatedAt": 1746580479503,
    "__edb_e__": "ZONESUB",
    "__edb_v__": "1"
}
```

Approximate Item size: 0.85 KB
