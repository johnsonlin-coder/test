## Entity: Monitoring Service

Stores bespoke configuration for monitoring services

ElectroDB Entity ID: monitor

### Patterns

Should support the following access patterns:

| Access Patterns                                    | Table/GSI | Operation  | Key Condition                                                                      | Filter | Notes |
| -------------------------------------------------- | --------- | ---------- | ---------------------------------------------------------------------------------- | ------ | ----- |
| Get monitoring service config                      | Table     | GetItem    | PK: $ms-care#mid_ULID<br/>SK: $monitor_1                                           | -      | -     |
| Get active monitoring services               | GSI1     | Query    | PK: $ms-care#mid_ULID<br/>SK: $monitor_1#isactive_true                             | -      | -     |
| Get active public monitoring services              | GSI1      | Query      | PK: $ms-care#isactive_true<br/>SK: begins with $monitor_1#ispublic_true            | -      | -     |
| Get active public monitoring services in australia | GSI1      | Query      | PK: $ms-care#isactive_true<br/>SK: begins with $monitor_1#ispublic_true#country_AU | -      | -     |
| Get active private monitoring services             | GSI1      | Query      | PK: $ms-care#isactive_true<br/>SK: begins with $monitor_1#ispublic_false           | -      | -     |
| Update monitoring service config                   | Table     | UpdateItem | PK: $ms-care#mid_ULID<br/>SK: $monitor_1                                           | -      | -     |

### Schema

| field          | type             | format                                                 | Description                                                          |
| -------------- | ---------------- | ------------------------------------------------------ | -------------------------------------------------------------------- |
| pk             | string (PK)      | $ms-care#mid_ULID                                      | Partition key will be the monitor id                                 |
| sk             | string (SK)      | $monitor_1                               | NA                                 |
| gsi1pk         | string (GSI1PK)  | $ms-care#isactive_true                                 | Partition key will be if the service is active                       |
| gsi1sk         | string (GSI1SK)  | $monitor_1#ispublic_true#country_AU#state_NSW#mid_ULID | Sort key is if the service is public, the country and the mid        |
| mid            | string           | ULID                                                   | Unique ID of the monitoring service                                  |
| name           | string           | Name of Service                                        | Name of the monitoring service                                       |
| website        | ?string          | https://www.example.com                                | Monitoring services website                                          |
| accountContact | ?map             | {contact}                                              | Account Contact per the Contact Detail Schema.                       |
| techContact    | ?map             | {contact}                                              | Technical Contact per the Contact Detail Schema.                     |
| isPublic       | boolean          | Code                                                   | Whether this service is available to all users                       |
| country        | string           | AU                                                     | ISO Country Code                                                     |
| state          | ?string          | NSW                                                    | State Code                                                           |
| city           | ?string          | Sydney                                                 | City Identifier                                                      |
| isActive       | boolean          | true                                                   | Whether monitoring service account is active or not                  |
| config         | map              | {config}                                               | Config per the Config Detail Schema.                                 |
| createdBy      | string           | principalResourceString                                | The principal that created the record.                               |
| createdAt      | number           | 1747398896789                                          | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| updatedBy      | ?string          | principalResourceString                                | The principal that last updated the record.                          |
| updatedAt      | ?number          | 1747398896789                                          | UTC Unix Epoch timestamp in ms of when this entry was last updated.  |
| \_\_edb_e\_\_  | string           | FIRMWARE                                               | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_  | string           | 1                                                      | Entity Version used by ElectroDb                                     |

Config Detail Schema

| field           | type   | format    | Description                                       |
| --------------- | ------ | --------- | ------------------------------------------------- |
| schema          | number | 1         | Version number used to describe the config schema |
| sos             | Map    | ?{setting} | Settings as per the setting Schema                |
| sos_cancel      | Map    | ?{setting} | Settings as per the setting Schema                |
| fall            | Map    | ?{setting} | Settings as per the setting Schema                |
| fall_cancel     | Map    | ?{setting} | Settings as per the setting Schema                |
| ping            | Map    | ?{setting} | Settings as per the setting Schema                |
| auto_answer     | Map    | ?{setting} | Settings as per the setting Schema                |
| zone_enter      | Map    | ?{setting} | Settings as per the setting Schema                |
| zone_leave      | Map    | ?{setting} | Settings as per the setting Schema                |
| location        | Map    | ?{setting} | Settings as per the setting Schema                |
| vitals          | Map    | ?{setting} | Settings as per the setting Schema                |
| battery_low     | Map    | ?{setting} | Settings as per the setting Schema                |
| battery_recover | Map    | ?{setting} | Settings as per the setting Schema                |
| device_on       | Map    | ?{setting} | Settings as per the setting Schema                |
| device_off      | Map    | ?{setting} | Settings as per the setting Schema                |
| mood            | Map    | ?{setting} | Settings as per the setting Schema                |

Setting Schema

| field     | type    | format           | Description                                                                             |
| --------- | ------- | ---------------- | --------------------------------------------------------------------------------------- |
| hook      | ?string | talius://1156461 | Will be a https endpoint for sending webhook events or a custom action as defined below |
| frequency | ?number | 24               | Frequency for a check in hours                                                          |
| threshold | ?number | 0.25             | Thrshold check - used for battery events                                                |
| allowlist | ?string | true             | Comma separated list of number to allow inbound calls from if set                       |

Contact Detail Schema

| field | type    | format      | Description             |
| ----- | ------- | ----------- | ----------------------- |
| name  | ?string | some name   | Contact Name            |
| email | ?string | some email  | Email for contact       |
| phone | ?string | +6561651654 | Phone number of contact |

### Webhooks

Hooks will be either a https endpoint to send pre-defined events to or a custom protocol that will trigger special actions or custom code logic.

- call://+13123131,+24234234234 - Calls numbers one or multiple comma separated numbers simultaneously
- call-rr://+13123131,+24234234234 - Calls number in round robin (sequential fashion)
- mailto://email1,email2 - Sends email to multiple one or comma separated emails
- sms://+13123131,+24234234234 - Sends sms to one or multiple comma separated numbers
- CUSTOM://someid - Triggers a bespoke code code logic e.g. talius://231312 trigger logic for talius event 231312

**Note**: **ec** can be used in place of a phone number and means emergency contacts.

**Note**: **es** can be used in place of a phone number and means the emergency services number for that country.

### Sample Object

```json
{
  "pk": "$ms-care#mid_01jwg2kkx4g152rkhge8cjts14",
  "sk": "$monitor_1",
  "gsi1pk": "$ms-care#isactive_true",
  "gsi1sk": "$monitor_1#ispublic_true#country_au#mid_01jwg2kkx4g152rkhge8cjts14",
  "mid": "01JWG2KKX4G152RKHGE8CJTS14",
  "name": "Big Brother Monitoring",
  "website": "https://big.bro.monitor",
  "accountContact": {
    "name": "Big Brother Monitoring",
    "email": "somone@big.bro.monitor",
    "phone": "+6121346545632"
  },
  "technicalContact": {
    "name": "Big Brother Monitoring",
    "email": "somone@big.bro.monitor",
    "phone": "+6121346545632"
  },
  "isPublic": true,
  "country": "AU",
  "state": "NSW",
  "city": "Sydney",
  "isActive": true,
  "config": {
    "schema": 1,
    "sos": { "hook": "talius://14454" },
    "sos_cancel": { "hook": "talius://2123" },
    "fall": { "hook": "talius://14454" },
    "fall_cancel": {
      "hook": "call-rr://+61424565325,+654265464321,+156465412,ec,es"
    },
    "ping": { "frequency": 24, "hook": "talius://14454" },
    "auto_answer": {
      "allowlist": "+61424565325,+654265464321,+156465412,ec,es"
    },
    "zone_enter": {
      "hook": "mailto://someone@something.com,test@example.com"
    },
    "zone_leave": {
      "hook": "mailto://someone@something.com,test@example.com"
    },
    "location": {
      "hook": "mailto://someone@something.com,test@example.com"
    },
    "vitals": {
      "hook": "mailto://someone@something.com,test@example.com"
    },
    "battery_low": {
      "threshold": 0.2,
      "hook": "talius://14454"
    },
    "battery_recover": {
      "threshold": 0.2,
      "hook": "talius://14424"
    },
    "device_on": {
      "hook": "talius://14454"
    },
    "device_off": {
      "hook": "talius://14424"
    },
    "mood": {
      "hook": "talius://14424"
    }
  },
  "createdAt": 1746580479503,
  "createdBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
  "__edb_e__": "MONITOR",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1.9 KB
