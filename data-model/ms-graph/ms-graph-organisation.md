## Entity: Organisation

Organisation profile information

ElectroDB Entity ID: org

### Patterns

Should support the following access patterns:

| Access Patterns         | Table/GSI | Operation    | Key Condition                        | Filter                                      | Notes |
| ----------------------- | --------- | ------------ | ------------------------------------ | ------------------------------------------- | ----- |
| Get org profile by id   | Table     | GetItem      | PK: $ms-graph#oid_ULID<br>SK: $org_1 | -                                           | -     |
| Get org profiles by ids | Table     | BatchGetItem | PK: $ms-graph#oid_ULID<br>SK: $org_1 | -                                           | -     |
| Search org by name      | GSI1      | Query        | PK: $ms-graph#nameinit_FIRST3CHARS   | searchString contains on each part of query | -     |
| Update org by id        | Table     | UpdateItem   | PK: $ms-graph#oid_ULID<br>SK: $org_1 | -                                           | -     |

## Entity Type: Organisation

General notes

### Schema

| field         | type            | format                         | Description                                                                                  |
| ------------- | --------------- | ------------------------------ | -------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-graph#oid_ULID             | Partition key will be the unique ORg ID.                                                     |
| sk            | string (SK)     | $org_1                         | Sort key is just the type                                                                    |
| gsi1pk        | string (GSI1PK) | $ms-graph#nameinit_FIRST3CHARS | GSI1 Partition key will be the first three chars of the orgs name                            |
| gsi1sk        | string (GSI1SK) | $org_1#oid_ULID                | Sort key is the unique Org ID                                                                |
| oid           | string          | ULID                           | Unique org Id (ULID based)                                                                   |
| tenant        | string          | AU/EU/US                       | The orgs tenanted region                                                                     |
| name          | string          | Smith Care                     | Organisation name                                                                            |
| description   | string          | Charity health care            | Description of the org                                                                       |
| website       | string          | https://www.example.com        | Organisations website. Include regex /^(https?:\/\/)?([\dA-Za-z-]+\.)+[A-Za-z]{2,}(\/\S*)?$/ |
| avatar        | string          | /fffff/ffff.png                | Orgs logo/image URL                                                                          |
| nameInit      | string          | smi                            | First three letters of name. Read-only. Automatically populated.                             |
| searchString  | string          | 'smith care example.com'       | Lowercase search string containing name parts. Read-only. Automatically populated.           |
| phoneNumber   | number          | +61481516132215                | Orgs phone number inclusive of international code. Include regex /^\+(1                      | [3-9]\d)\d{7,14}$/ |
| orgType       | string          | code                           | One of: "spacetalk","school", "care_institution", "business", "non_profit", "government"     |
| country       | string          | AU                             | ISO country code. ORgs primary country of residence. Include regex /^[A-Z]{2}$/              |
| address       | List[Map]       | [{address}]                    | Refer Address Detail Schema below                                                            |
| isActive      | boolean         | true                           | Whether org account is active or not                                                         |
| config        | Map             | {config}                       | Refer Org Profile Config Detail Schema below                                                 |
| createdAt     | number          | 1747398896789                  | UTC Unix Epoch timestamp in ms of when this entry was first created.                         |
| updatedAt     | ?number         | 1747398896789                  | UTC Unix Epoch timestamp in ms of when this entry was last updated.                          |
| \_\_edb_e\_\_ | string          | ORG                            | Entity Type used by ElectroDb                                                                |
| \_\_edb_v\_\_ | string          | 1                              | Entity Version used by ElectroDb                                                             |

Org Profile Config detail schema...

| field         | type         | format           | Description                                                                    |
| ------------- | ------------ | ---------------- | ------------------------------------------------------------------------------ |
| timezone      | string       | Australia/Sydney | Orgs timezone                                                                  |
| locale        | string       | en_au            | Orgs preferred language. Include regex /^[a-z]{2,3}(-[A-Z][a-z]{3})?(-[A-Z]{2} | -\d{3})?$/ |
| cidrAllowlist | ?Set[string] | ["0.0.0.0/0"]    | Approved login Cidrs                                                           |
| schema        | number       | 1                | Version number used to describe the config schema. Default value is 1.         |

Address Detail Schema

| field    | type    | format          | Description                          |
| -------- | ------- | --------------- | ------------------------------------ |
| primary  | boolean | true            | Indicate the default/primary address |
| name     | string  | Home            | Identifier for the address           |
| address1 | ?string | L1 Spaces       | Address Line 1                       |
| address2 | ?string | 60 Martin Place | Address Line 2                       |
| city     | ?string | Sydney          | City                                 |
| postcode | ?string | 5000            | Post/Zip Code                        |
| state    | ?string | NSW             | State                                |
| country  | string  | AU              | ISO country code                     |

### Sample Object

```json
{
  "pk": "$ms-graph#oid_01jw6b927mt1x0gcn50xbcsgvx",
  "sk": "$org_1",
  "gsi2pk": "$ms-graph#nameinit_smi",
  "gsi2sk": "$org_1#oid_01jw6b927mt1x0gcn50xbcsgvx",
  "oid": "01JW6B927MT1X0GCN50XBCSGVX",
  "tenant": "AU",
  "name": "Smith Care",
  "description": "Charity health care",
  "website": "https://www.example.com",
  "avatar": "ms-graph/avatar/org/01JW6B927MT1X0GCN50XBCSGVX/avatar.png",
  "nameInit": "smi",
  "searchString": ["smith care example.com"],
  "phoneNumber": "+61213254646",
  "orgType": "care_institution",
  "country": "AU",
  "isActive": true,
  "address": [
    {
      "primary": true,
      "id": "home",
      "address1": "L1 Spaces",
      "address2": "60 Martin Place",
      "city": "Sydney",
      "postcode": "2000",
      "state": "NSW",
      "country": "AU",
    }
  ],
  "config": {
    "timezone": "Australia/Sydney",
    "locale": "en_au",
    "cidrAllowlist": ["0.0.0.0/0"],
    "schema": 1,
  },
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "ORG",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1 KB
