## Entity: Health Profile

Stores health profile information to be shown under medic alert mode. Also used to help with calculating sensitivity for fall detection.

ElectroDB Entity ID: healthprof

### Patterns

Should support the following access patterns:

| Access Patterns                        | Table/GSI | Operation    | Key Condition                                  | Filter | Notes |
| -------------------------------------- | --------- | ------------ | ---------------------------------------------- | ------ | ----- |
| Get health profile for user            | Table     | GetItem      | PK: $ms-wellness#uid_ULID<br>SK: $healthprof_1 | -      | -     |
| Get health profiles for multiple users | Table     | BatchGetItem | PK: $ms-wellness#uid_ULID<br>SK: $healthprof_1 | -      | -     |
| Update health profile for user         | Table     | UpdateItem   | PK: $ms-wellness#uid_ULID<br>SK: $healthprof_1 | -      | -     |

### Schema

| field         | type        | format                  | Description                                                                                                |
| ------------- | ----------- | ----------------------- | ---------------------------------------------------------------------------------------------------------- |
| pk            | string (PK) | $ms-wellness#uid_ULID   | Partition key will be the affected or acting entity. e.g. user impacted, user who acted or group acted on. |
| sk            | string (SK) | $healthprof_1           | Sort key is the sortable unique event ULID                                                                 |
| uid           | string      | ULID                    | User ID to which the profile relates                                                                       |
| schema        | number      | 1                       | Version number used to describe the profile schema                                                         |
| profile       | map         | {...}                   | Data object with the health profile data                                                                   |
| createdAt     | number      | 1747398896789           | UTC Unix Epoch timestamp in ms of when this entry was first created.                                       |
| updatedAt     | number      | 1747398896789           | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                        |
| updatedBy     | string      | principalResourceString | The principal that last updated this profile.                                                              |
| \_\_edb_e\_\_ | string      | HEALTHPROF              | Entity Type used by ElectroDb                                                                              |
| \_\_edb_v\_\_ | string      | 1                       | Entity Version used by ElectroDb                                                                           |

Profile schema...

| field               | type      | Description                                                                                                                  |
| ------------------- | --------- | ---------------------------------------------------------------------------------------------------------------------------- |
| conditions          | ?string   | OPTIONAL Free text.                                                                                                          |
| allergies           | ?string   | OPTIONAL Free text.                                                                                                          |
| bloodType           | ?string   | OPTIONAL One of o-pos, o-neg, a-pos, a-neg, b-pos, b-neg, ab-pos, ab-neg.                                                    |
| gp                  | ?map      | OPTIONAL Json object with free text for fields name, number and address                                                      |
| movementType        | ?number   | OPTIONAL 0 = gentle, 1 = comfortable, 3 = rigorous                                                                           |
| recentFalls         | ?number   | OPTIONAL 2 = 1 in the last 3 months, 1 = 1+ between 3 and 12 months ago, 0 = none in last 12 months                          |
| medications         | ?[string] | OPTIONAL From list: sedatives, anti-depressants, anti-parkinsons, diuretics, anti-hypertensives, hypnotics, sleeping-tablets |
| medicationsOther    | ?string   | OPTIONAL Free text.                                                                                                          |
| psychDisorders      | ?[string] | OPTIONAL From list: anxiety, depression                                                                                      |
| dizzySpells         | ?boolean  | OPTIONAL true if yes                                                                                                         |
| height              | ?number   | OPTIONAL height in CM                                                                                                        |
| weight              | ?number   | OPTIONAL weight in KG                                                                                                        |
| dob                 | ?string   | OPTIONAL date of birth in YYYY-MM-DD                                                                                         |
| fallSensitivityCalc | ?number   | OPTIONAL calculated fall sensitivity                                                                                         |
| fallSensitivitySel  | ?number   | OPTIONAL selected fall sensitivity                                                                                           |
| gender              | ?string   | OPTIONAL selected gender - male or female                                                                                    |

### Sample Object

```json
{
    "pk": "$ms-wellness#uid_01jt2fajc1q9jkp913rhjhxx4k",
    "sk": "$healthprof_1",
    "uid": "01JT2FAJC1Q9JKP913RHJHXX4K",
    "schema": 1,
    "profile": {
        "conditions": "sneezy",
        "allergies": "hayfever",
        "bloodType": "o-neg",
        "gp": {
            "name": "dr x",
            "phone": "+61213216546",
            "address": "Some address, somewhere"
        },
        "movementType": 0,
        "recentFalls": 1,
        "medications": ["anti-depressants", "diuretics"],
        "medicationsOther": "takes blood thinners",
        "psychDisorders": ["anxiety"],
        "dizzySpells": false,
        "height": 162.0,
        "weight": 85.6,
        "dob": "1965-01-26",
        "gender": "female",
        "fallSensitivityCalc": 1,
        "fallSensitivitySel": 2
    },
    "createdAt": 1747398896789,
    "updatedAt": 1746580479503,
    "updatedBy": "user:01JT2FAJC1Q9JKP913RHJHXX4K/impsession:01JT2N4D8ZHKP0VGBQE8RJPZHM",
    "__edb_e__": "HEALTHPROF",
    "__edb_v__": "1"
}
```

Approximate Item Size: 0.85 KB
