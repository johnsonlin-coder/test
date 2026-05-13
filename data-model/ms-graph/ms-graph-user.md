## Entity: User

User profile information

ElectroDB Entity ID: user

### Patterns

Should support the following access patterns:

| Access Patterns             | Table/GSI | Operation    | Key Condition                                        | Filter                                      | Notes |
| --------------------------- | --------- | ------------ | ---------------------------------------------------- | ------------------------------------------- | ----- |
| Get user by id              | Table     | GetItem      | PK: $ms-graph#uid_ULID<br>SK: $user_1                | -                                           | -     |
| Get users by ids            | Table     | BatchGetItem | PK: $ms-graph#uid_ULID<br>SK: $user_1                | -                                           | -     |
| Search user by email        | GSI1      | Query        | PK: $ms-graph#email_EMAIL<br>SK: $user_1             | -                                           | -     |
| Search user by phone number | GSI3      | Query        | PK: $ms-graph#phonenumber_PHONENUMBER<br>SK: $user_1 | -                                           | -     |
| Search user by surname      | GSI2      | Query        | PK: $ms-graph#lastnameinit_FIRST3CHARS               | searchTokens contains on each part of query | -     |
| Update user by id           | Table     | UpdateItem   | PK: $ms-graph#uid_ULID<br>SK: $user_1                | -                                           | -     |

### Schema

| field                | type            | format                                | Description                                                                                                                                                                       |
| -------------------- | --------------- | ------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| pk                   | string (PK)     | $ms-graph#uid_ULID                    | Partition key will be the unique User ID.                                                                                                                                         |
| sk                   | string (SK)     | $user_1                               | Sort key is just the type                                                                                                                                                         |
| gsi1pk               | string (GSI1PK) | $ms-graph#email_EMAIL                 | GSI1 Partition key will be the users primary email address                                                                                                                        |
| gsi1sk               | string (GSI1SK) | $user_1                               | Sort key is just the type                                                                                                                                                         |
| gsi2pk               | string (GSI2PK) | $ms-graph#lastnameinit_FIRST3CHARS    | GSI2 Partition key will be the firth three chars of the users surname                                                                                                             |
| gsi2sk               | string (GSI2SK) | $user_1#uid_ULID                      | Sort key is the unique User ID                                                                                                                                                    |
| gsi3pk               | string (GSI3PK) | $ms-graph#phonenumber_+61481516132215 | GSI3 Partition key will be the phone number                                                                                                                                       |
| gsi3sk               | string (GSI3SK) | $user_1#uid_ULID                      | Sort key is the unique User ID                                                                                                                                                    |
| uid                  | string          | ULID                                  | Unique user Id (ULID based)                                                                                                                                                       |
| tenant               | string          | AU/EU/US                              | The users tenanted region                                                                                                                                                         |
| email                | ?string         | a@example.com                         | Users primary contact and login address. Stored lowercase. If an old subuser this will default to <spacetalkID>@appuser.spacetalk.co. Include regex /^[^\s@]+@[^\s@]+\.[^\s@]+$/. |
| emailVerified        | ?boolean        | true                                  | Whether primary email is verified                                                                                                                                                 |
| displayName          | string          | Jane Smith                            | Users preferred name                                                                                                                                                              |
| firstName            | string          | Jane                                  | Users actual first name                                                                                                                                                           |
| lastName             | ?string          | Smith                                 | Users actual surname                                                                                                                                                              |
| lastNameInit         | ?string          | smi                                   | First three letters of lastname. Read-only. Automatically populated.                                                                                                              |
| searchString         | string          | 'smith jane'                          | Lowercase search string containing name parts. Read-only. Automatically populated.                                                                                                |
| avatar               | ?string         | /fffff/ffff.png                       | Users profile picture                                                                                                                                                             |
| phoneNumber          | ?string         | +61481516132215                       | Users phone number inclusive of international code normalised to remove spaces, dashes and brackets. Include regex /^\+(1                                                         | [3-9]\d)\d{7,14}$/ |
| phoneNumberVerified  | ?boolean        | true                                  | Whether phone number is verified                                                                                                                                                  |
| country              | string          | AU                                    | ISO country code. Users primary country of residence. Include regex /^[A-Z]{2}$/                                                                                                  |
| dob                  | ?string          | YYYY-MM-DD                            | ISO Format DOB. Include regex /^\d{4}-\d{2}-\d{2}$/                                                                                                                               |
| address              | ?List[Map]      | [{address}]                           | Refer Address Detail Schema below                                                                                                                                                 |
| isActive             | boolean         | true                                  | Whether user account is active or not                                                                                                                                             |
| isBlocked             | boolean         | false                                  | Whether user account is blocked or not                                                                                                                                             |
| config               | Map             | {config}                              | Refer Profile Config Detail Schema below                                                                                                                                          |
| identityVerification | ?Map            | {identityVerification}                | Refer Idn Detail Schema below                                                                                                                                                     |
| createdAt            | number          | 1747398896789                         | UTC Unix Epoch timestamp in ms of when this entry was first created. Read-only.                                                                                                   |
| updatedAt            | ?number         | 1747398896789                         | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                                                                                               |
| \_\_edb_e\_\_        | string          | USER                                  | Entity Type used by ElectroDb                                                                                                                                                     |
| \_\_edb_v\_\_        | string          | 1                                     | Entity Version used by ElectroDb                                                                                                                                                  |

Profile Config detail schema...

| field            | type         | format            | Description                                                                     |
| ---------------- | ------------ | ----------------- | ------------------------------------------------------------------------------- |
| timezone         | string       | Australia/Sydney  | Users timezone                                                                  |
| locale           | string       | en-au             | Users preferred language. Include regex /^[a-z]{2,3}(-[A-Z][a-z]{3})?(-[A-Z]{2} | -\d{3})?$/ |
| blockedUserIds | ?Set[string] | ["ulid"] | Blocked user ids                                         |
| schema           | ?number      | 1                 | Version number used to describe the config schema                               |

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

Identity Verification Config detail schema...

| field              | type   | format          | Description                                                 |
| ------------------ | ------ | --------------- | ----------------------------------------------------------- |
| id                 | string | ffj324j23j23oii | Unique ID from id verification provider                     |
| provider           | string | frankieone      | Code indicating provider - one of "frankieone", "equifax"   |
| status             | string | VERIFIED        | one of "VERIFIED" or "UNVERIFIED"                           |
| dateOfVerification | number | 1747398896789   | UTC Unix Epoch timestamp when the verification was complete |

### Sample Object

```json
{
  "pk": "$ms-graph#uid_01jt2fajc1q9jkp913rhjhxx4k",
  "sk": "$user_1",
  "gsi1pk": "$ms-graph#email_sean.bryceland+test31@spacetalk.co",
  "gsi1sk": "$user_1",
  "gsi2pk": "$ms-graph#lastnameinit_bte",
  "gsi2sk": "$user_1#uid_01k0jv9hrc6cp3mzcev76weng6",
  "gsi3pk": "$ms-graph#phonenumber_+6100000000",
  "gsi3sk": "$user_1#uid_01k0jv9hrc6cp3mzcev76weng6",
  "uid": "01JW6B927MT1X0GCN50XBCSGVX",
  "tenant": "AU",
  "email": "sean.bryceland@spacetalk.co",
  "emailVerified": true,
  "displayName": "Seán Bryceland",
  "firstName": "Sean",
  "lastName": "Bryceland",
  "lastNameInit": "bry",
  "searchString": "bryceland sean",
  "avatar": "ms-graph/avatar/user/01JW6B927MT1X0GCN50XBCSGVX/avatar.png",
  "phoneNumber": "+61213254646",
  "phoneNumberVerified": true,
  "country": "AU",
  "dob": "2001-10-05",
  "isActive": true,
  "isBlocked": false,
  "config": {
    "timezone": "Australia/Sydney",
    "locale": "en-au",
    "blockedUserIds": ["01XD7J927MT1X0GCN50XBCSGUI"],
    "schema": 1,
  },
  "identityVerification": {
    "id": "fdsfsdf1s61",
    "provider": "frankieone",
    "status": "VERIFIED",
    "dateOfVerification": 1746580479503,
  },
  "address": [
    {
      "primary": true,
      "name": "home",
      "address1": "L1 Spaces",
      "address2": "60 Martin Place",
      "city": "Sydney",
      "postcode": "2000",
      "state": "NSW",
      "country": "AU",
    }
  ],
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "USER",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1.4 KB
