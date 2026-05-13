## Entity: Offer

Defines a mobile plan offer.

ElectroDB Entity ID: offer

### Patterns

Should support the following access patterns:

| Access Patterns                    | Table/GSI | Operation  | Key Condition                                                      | Filter | Notes |
| ---------------------------------- | --------- | ---------- | ------------------------------------------------------------------ | ------ | ----- |
| Get mobile offer by id             | Table     | GetItem    | PK: $ms-mobile#ofid_ULID<br>SK: $offer_1                           | -      | -     |
| Get active mobile offers by region | GSI1      | Query      | PK: $ms-mobile#country_AU<br>SK: greater than $offer_1#enddate_NOW | -      | -     |
| Update mobile offer by id          | Table     | UpdateItem | PK: $ms-mobile#ofid_ULID<br>SK: $offer_1                           | -      | -     |

### Schema

| field         | type            | format                               | Description                                                          |
| ------------- | --------------- | ------------------------------------ | -------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-mobile#ofid_ULID                 | Partition key will be the offer unique id .                          |
| sk            | string (SK)     | $offer_1                             | Sort key is just the type                                            |
| gsi1pk        | string (GSI1PK) | $ms-mobile#country_AU                | GSI1 Partition key will be the region                                |
| gsi1sk        | string (GSI1SK) | $offer_1#enddate_TIMESTAMP#ofid_ULID | Sort key is just the offer end date and id                           |
| ofid          | string          | ULID                                 | Unique offer ULID                                                    |
| country       | string          | AU                                   | ISO Country code to where the offer is valid.                        |
| provider      | string          | code                                 | Provider type.                                                       |
| providerId    | string          | uniqueId                             | Unique ID provided by the network provider for the offer             |
| SKU           | string[]        | [STMOBILE-6M]                        | List of SKUs for that offer                                          |
| details       | Map             | {planDetails}                        | Refer plan details schema below                                      |
| endDate       | ?number         | 1746580479                           | UNIX Epoch End date in S. Defaults to 2099-12-31 23:59:59            |
| createdAt     | number          | 1747398896789                        | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| createdBy     | string          | principalResourceString              | ID of the user or system who created the subscription                |
| updatedAt     | ?number         | 1747398896789                        | UTC Unix Epoch timestamp in ms of when this entry was updated.       |
| updatedBy     | ?string         | principalResourceString              | ID of the user or system who cancelled the subscription              |
| cancelledAt   | ?number         | 1746580479503                        | UNIX Epoch Time in ms that the subscription was cancelled            |
| cancelledBy   | ?string         | principalResourceString              | ID of the user or system who cancelled the subscription              |
| \_\_edb_e\_\_ | string          | OFFER                                | Entity Type used by ElectroDb                                        |
| \_\_edb_v\_\_ | string          | 1                                    | Entity Version used by ElectroDb                                     |

Provider type will be one of:

- au-telstra-octane
- us-gigs

Plan Details schema

| field           | type           | format    | Description                                                                       |
| --------------- | -------------- | --------- | --------------------------------------------------------------------------------- |
| schema          | number         | 1         | Schema for rendering purposes .                                                   |
| marketingUrl    | ?string        | URL       | Link to marketing page.                                                           |
| cisUrl          | ?string        | URL       | Link to CIS page.                                                                 |
| bestOffer       | boolean        | true      | Whether to flag this as the best offer                                            |
| type            | string         | code      | Indicator of plan type - handset, wearable, handset-datatopup, wearable-datatopup |
| discountPercent | ?number        | 0.2       | PErcentage to report to users.                                                    |
| labelId         | string         | some-code | Id used to determine what translations to show to user                            |
| gb              | number         | 30        | Available data in the plan                                                        |
| duration        | ?number        | 20        | Renewal frequency                                                                 |
| price           | number         | 25.99     | Price to report                                                                   |
| currency        | string         | AUD       | ISO currency code                                                                 |
| inclusions      | string[]       | ["code"]  | list of inclusion labels to display for plan                                      |
| pleaseNote      | string[]       | ["note"]  | list of notes to display for plan                                                 |
| showMore        | string[]       | ["note"]  | list of notes to info for plan                                                    |

Inclusions can be from the following list:

- data-gift
- esim
- unlimited-au-calls-texts
- 4g-network
- 5g-network
- bank-500gb
- app
- number-port
- unlimited-calls-texts-15-countries

SKU Details

| field           | type     | format                    | Description                                                                       |
| --------------- | -------- | ------------------------- | --------------------------------------------------------------------------------- |
| sku             | string   | STMOBILEAU-10GB           | SKU ID                                                                            |
| voucherType     | string   | au-tiab-first-period-paid | One of "au-tiab-first-period-paid", "au-tiab-prepurchased-plan".                  |

### Sample Object

```json
{
  "pk": "$ms-mobile#ofid_01jwj2k41ennzhhrb51k076p9g",
  "sk": "$offer_1",
  "gsi1pk": "$ms-mobile#country_au",
  "gsi1sk": "$offer_#enddate_1746580479#ofid_01jwj2k41ennzhhrb51k076p9g",
  "ofid": "01JWJ2K41ENNZHHRB51K076P9G",
  "country": "AU",
  "provider": "au-telstra-octane",
  "providerId": "1654fgr4",
  "skus" :[
        {
            "sku": "STMOBILEAU-10GB",
            "voucherType": "au-tiab-first-period-paid"
        }
    ],
  "details": {
    "schema": 1,
    "marketingUrl": "https://spacetalk.co/products/10gb-mobile-plan",
    "cisUrl": "https://cdn.shopify.com/s/files/1/2141/2237/files/Spacetalk-Mobileplans-CIS-6799c575a8048_1738130805688.pdf?v=1738291490",
    "bestOffer": true,
    "type": "handset",
    "discountPercent": 0.2,
    "labelId": "10gb-4g",
    "gb": 30,
    "duration": 30,
    "price": 19.99,
    "currency": "AUD",
    "inclusions": ["data-gift", "esim", "bank-500gb"]
  },
  "endDate": 1746580479,
  "createdAt": 1746580479503,
  "createdBy": "user:01JWJ2CDK5N0ABQT1R7HAM4AJH",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JWJ2CDK5N0ABQT1R7HAM4AJH",
  "__edb_e__": "OFFER",
  "__edb_v__": "1"
}
```

Approximate Item Size: 1 KB
