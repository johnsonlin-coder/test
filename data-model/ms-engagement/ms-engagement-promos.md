## Entity: Promo

Stores promo configuration to make available to users groups or orgs meeting set criteria (normally linked to a segment)

ElectroDB Entity ID: promo

### Patterns

Should support the following access patterns:

| Access Patterns       | Table/GSI | Operation  | Key Condition                                                | Filter | Notes |
| --------------------- | --------- | ---------- | ------------------------------------------------------------ | ------ | ----- |
| Get all promos        | Table     | Query      | PK: $ms-engagement<br>SK: begins with $promo_1               | -      | -     |
| Get all active promos | GSI1      | Query      | PK: $ms-engagement<br/>SK: greater than $promo_1#enddate_NOW | -      | -     |
| Update promo          | Table     | UpdateItem | PK: $ms-engagement<br>SK: $promo_1#promoid_ULID              | -      | -     |
| Create promo          | Table     | PutItem    | PK: $ms-engagement<br>SK: $promo_1#promoid_ULID              | -      | -     |

### Schema

| field         | type            | format                                  | Description                                                                    |
| ------------- | --------------- | --------------------------------------- | ------------------------------------------------------------------------------ |
| pk            | string (PK)     | $ms-engagement                          | Partition key will be the service name                                         |
| sk            | string (SK)     | $promo_1#promoid_ULID                   | Sort key is the unique Promo Id                                                |
| gsi1pk        | string (GSI1PK) | $ms-engagement                          | Partition key will be the service name                                         |
| gsi1sk        | string (GSI1SK) | $promo_1#enddate_TIMESTAMP#promoid_ULID | Sort key is the end date and promo id                                          |
| pid           | string          | ULID                                    | Unique ID for the promo                                                        |
| name          | string          | promo name                              | Human readable description of the promo                                        |
| description   | ?string         | Some description of the promo           | Human readable description of the promo                                        |
| weight        | number          | 1                                       | Number between 0 and 10 indicating the weight of this promo compared to others |
| endDate       | ?number         | 1746580479                              | UNIX Epoch End date in S. Defaults to 2099-12-31 23:59:59                      |
| config        | Map             | {config}                                | Config object                                                                  |
| createdAt     | number          | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was first created.           |
| createdBy     | string          | principalResourceString                 | ID of the user or system who created the promo                          |
| updatedAt     | ?number         | 1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was updated.                 |
| updatedBy     | ?string         | principalResourceString                 | ID of the user or system who updated the promo                        |
| \_\_edb_e\_\_ | string          | PROMO                                   | Entity Type used by ElectroDb                                                  |
| \_\_edb_v\_\_ | string          | 1                                       | Entity Version used by ElectroDb                                               |

Promo Config schema...

| field      | type   | Description           |
| ---------- | ------ | --------------------- |
| schema     | number | Config version number |
| app_phone  | ?Map   | {platformConfig}      |
| app_tablet | ?Map   | {platformConfig}      |
| web        | ?Map   | {platformConfig}      |

Platform Config schema...

| field       | type    | Description                                              |
| ----------- | ------- | -------------------------------------------------------- |
| type        | string  | one of banner_horizontal, banner_vertical, splash, modal |
| title       | ?string | i18n id of the title string for a modal                  |
| description | ?string | i18n id of the description string for a modal            |
| link        | ?string | https string for a link/call to action                   |
| image       | ?string | https string for an image to display                     |

### Sample Object

```json
{
  "pk": "$ms-engagement",
  "sk": "$promo_1#pid_01jxypfeyykbhp8sv8sj99vgc1",
  "gsi1pk": "$ms-engagement",
  "gsi1sk": "$promo_1#enddate_1746580479#pid_01jxypfeyykbhp8sv8sj99vgc1",
  "pid": "01JXYPFEYYKBHP8SV8SJ99VGC1",
  "name": "some human readable name",
  "description": "some human readable description",
  "endDate": 1746580479,
  "weight": 5,
  "config": {
    "schema": 1,
    "app_phone": {
      "type": "banner_horizontal",
      "image": "https://wwww.spacetalk.co/promo/image_{lang}.png",
      "link": "https://wwww.spacetalk.co/promo"
    },
    "app_tablet": {
      "type": "splash",
      "image": "https://wwww.spacetalk.co/promo/image_{lang}.png",
      "link": "https://wwww.spacetalk.co/promo"
    },
    "web": {
      "type": "modal",
      "title": "title-id",
      "description": "description-id",
      "link": "https://wwww.spacetalk.co/promo/{special_voucher_a}"
    }
  },
  "createdAt": 1746580479503,
  "createdBy": "system/x",
  "updatedAt": 1746580479503,
  "updatedBy": "system/x",
  "__edb_e__": "PROMO",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1.2 KB
