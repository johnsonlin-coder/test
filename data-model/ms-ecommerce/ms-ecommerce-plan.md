## Entity: Plan

Subscription Plans define our subscribable offerings inclusive of features, rate limits and pricing.
Feature IDs, Country IDs and Currencies come from ms-common.
Enterprise plans will generally only have one country and price.
Countries may have a specific price. Regions e.g. May also have a price if no country price is available.

ElectroDB Entity ID: plan

### Patterns

Should support the following access patterns:

| Access Patterns             | Table/GSI | Operation  | Key Condition                                                            | Filter | Notes |
| --------------------------- | --------- | ---------- | ------------------------------------------------------------------------ | ------ | ----- |
| Get all active plans        | GSI1      | Query      | PK: $ms-ecommerce#isActive_true                                          | -      | -     |
| Get all active public plans | GSI1      | Query      | PK: $ms-ecommerce#isActive_true<br>SK: begins with $plan_1#isPublic_true | -      | -     |
| Get all plans               | Table     | Scan       | PK: $ms-ecommerce                                                        | -      | -     |
| Get plan                    | Table     | Query      | PK: $ms-ecommerce<br>SK: $plan_1#pid_NAME                                | -      | -     |
| Update plan                 | Table     | UpdateItem | PK: $ms-ecommerce<br>SK: $plan_1#pid_NAME                                | -      | -     |
| Create plan                 | Table     | PutItem    | PK: $ms-ecommerce<br>SK: $plan_1#pid_NAME                                | -      | -     |

### Schema

| field        | type            | format                               | Description                                                          |
| ------------ | --------------- | ------------------------------------ | -------------------------------------------------------------------- |
| pk           | string (PK)     | $ms-ecommerce                        | Partition key will be just the service name.                         |
| sk           | string (SK)     | $plan_1#pid_ID                       | Sort key is the type and plan id                                     |
| gsi1pk       | string (GSI1PK) | $ms-ecommerce#isactive_true          | Partition key will be whether the plan is active or not              |
| gsi1sk       | string (GSI1SK) | $plan_1#ispublic_true#pid_ID         | Sort key is whether the plan is public and its id.                   |
| pid          | string          | some-plan                            | Unique name of the Plan (id format for translation)                  |
| schema       | number          | 1                                    | Version number used to describe the data schema                      |
| tier         | number          | 1                                    | Sortable indicator of plan level, 0 being lowest                     |
| isActive     | boolean         | true                                 | Whether this plan is available for new subscriptions                 |
| isPublic     | boolean         | true                                 | Whether this plan is available to all users                          |
| features     | List[Map]       | [{feature}]                          | Data object that specifies plan features and limits                  |
| availability | List[Map]       | [{Availability}]                     | Data object that specifies country availability and price            |
| createdAt    | number          | 1747398896789                        | UTC Unix Epoch timestamp in ms of when this entry was first created. |
| createdBy    | string          | principalResourceString              | ID of the user or system who created the subscription                |
| updatedAt    | ?number         | 1747398896789                        | UTC Unix Epoch timestamp in ms of when this entry was updated.       |
| updatedBy    | ?string         | principalResourceString              | ID of the user or system who cancelled the subscription              |

Feature schema...

| field     | type     | Description                                                |
| --------- | -------  | ---------------------------------------------------------- |
| id        | string   | Feature ID included with this plan                         |
| limit     | ?number  | Optional limit on the number of inclusions of this feature |
| unlimited | ?boolean | Indicates if feature is unlimited                          |
| active.   | ?boolean | Indicates if feature is active.                            |

Availability schema...

| field  | type    | Description                                            |
| ------ | ------- | ------------------------------------------------------ |
| google | string  | Price in the corresponding store                       |
| apple  | string  | Price in the corresponding store                       |
| freq   | code    | Frequency. One of "monthly", "annual". Default monthly |

### Sample Objects

```json
{
 "pk": "$ms-ecommerce",
 "sk": "$plan_1#pid_plus:watch",
 "availability": [
  {
   "apple": "amt_device/amt3_sub_2a",
   "freq": "monthly",
   "google": "amt3_sub_2/p1m"
  },
  {
   "apple": "amt_device/amt3_sub_2a_12",
   "freq": "annual",
   "google": "amt3_sub_2_12/p12m"
  }
 ],
 "createdAt": 1758261324177,
 "createdBy": "01K2GR135QMFPNK65C8XS0T8K0",
 "features": [
  {
   "active": true,
   "id": "space-create",
   "limit": 5
  },
  {
   "active": true,
   "id": "space-join",
   "unlimited": true
  },
  {
   "active": true,
   "id": "space-member",
   "limit": 99
  },
  {
   "active": true,
   "id": "location-history",
   "limit": 14
  },
  {
   "active": true,
   "id": "routes",
   "limit": 5
  },
  {
   "active": true,
   "id": "places",
   "limit": 5
  },
  {
   "active": true,
   "id": "chat"
  },
  {
   "active": true,
   "id": "video-chat-with-watch"
  },
  {
   "active": true,
   "id": "managed-users"
  },
  {
   "active": true,
   "id": "pair-watch-st"
  },
  {
   "active": true,
   "id": "pair-watch-non-st",
   "limit": 2
  },
  {
   "active": true,
   "id": "wellness"
  },
  {
   "active": true,
   "id": "school-mode"
  },
  {
   "active": true,
   "id": "sos-alert"
  }
 ],
 "gsi1pk": "$ms-ecommerce#isactive_true",
 "gsi1sk": "$plan_1#ispublic_true#pid_plus:watch",
 "isActive": true,
 "isPublic": true,
 "pid": "plus:watch",
 "schema": 1,
 "tier": 2,
 "updatedAt": 1758264041179,
 "updatedBy": "01K2GR135QMFPNK65C8XS0T8K0",
 "__edb_e__": "PLAN",
 "__edb_v__": "1"
}
```

Approximate Item size: 1.2K
