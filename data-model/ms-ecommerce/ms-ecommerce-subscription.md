## Entity: Subscription

Masters data relating to paid Subscriptions. Generally will be created by a third party system e.g. Apple Store, Google Store, Stripe or Braintree
Methods come from ms-common.

ElectroDB Entity ID: sub

### Patterns

Should support the following access patterns:

| Access Patterns                                       | Table/GSI | Operation  | Key Condition                                                                                                                  | Filter | Notes |
| ----------------------------------------------------- | --------- | ---------- | ------------------------------------------------------------------------------------------------------------------------------ | ------ | ----- |
| Get entity subs                                       | GSI1      | Query      | PK: $ms-ecommerce#payer_uid_ULID<br/>SK: begins with $sub_1                                                                    | -      | -     |
| Get entity active subs                                | GSI1      | Query      | PK: $ms-ecommerce#payer_uid_ULID<br/>SK: begins with $sub_1#isactive_true                                                      | -      | -     |
| Get all active subs for method ending in a time frame | GSI2      | Query      | PK: $ms-ecommerce#method_xxx#isactive_true<br/>SK: between $sub_1#enddate_TIMESTAMP and $sub_1#isactive_true#enddate_TIMESTAMP | -      | -     |
| Get all active subs by method                         | GSI2      | Query      | PK: $ms-ecommerce#method_xxx#isactive_true<br/>SK: begins with $sub_1                                                          | -      | -     |
| List subs by method cust id                           | GSI3      | Query      | PK: $ms-ecommerce#method_XXX#methodcustid_XXXX<br/>SK: begins with $sub_1                                                      | -      | -     |
| Get sub by method cust and sub id                     | GSI3      | GetItem    | PK: $ms-ecommerce#method_XXX#methodcustid_XXXX<br/>SK: $sub_1#methodsubid_XXX                                                  | -      | -     |
| Get sub by plan and payer id                          | GSI4      | GetItem    | PK: $ms-ecommerce#pid_XXXX<br/>SK: $sub_1#payer_XXXX                                                                           | -      | -     |
| Update sub                                            | Table     | UpdateItem | PK: $ms-ecommerce#sid_ULID<br/>SK: $sub_1                                                                                      | -      | -     |
| Create sub                                            | Table     | PutItem    | PK: $ms-ecommerce#sid_ULID<br/>SK: $sub_1                                                                                      | -      | -     |
| Get sub by id                                         | Table     | GetItem    | PK: $ms-ecommerce#sid_ULID<br/>SK: $sub_1                                                                                      | -      | -     |

### Schema

| field         | type            | format                                                            | Description                                                                                                                       |
| ------------- | --------------- | ----------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-ecommerce#sid_ULID                                            | Partition key will be the unique sub id.                                                                                          |
| sk            | string (SK)     | $sub_1                                                            | Sort key is the type                                                                                                              |
| gsi1pk        | string (GSI1PK) | $ms-ecommerce#payer_uid_ULID                                      | Partition key will be the payer id                                                                                                |
| gsi1sk        | string (GSI1SK) | $sub_1#isactive_true#method_xxx#methodcustid_XXXX#methodsubid_XXX | Sort key is the active flag and sub id.                                                                                           |
| gsi2pk        | string (GSI2PK) | $ms-ecommerce#method_xxx#isactive_true                            | Partition key will be the method id                                                                                               |
| gsi2sk        | string (GSI2SK) | $sub_1#enddate_TIMESTAMP#methodcustid_XXXX#methodsubid_XXX        | Sort key is the active flag, end time, and sub id                                                                                 |
| gsi3pk        | string (GSI3PK) | $ms-ecommerce#method_xxx#methodcustid_XXXX                        | Partition key will be the method id                                                                                               |
| gsi3sk        | string (GSI3SK) | $sub_1#methodsubid_XXX                                            | Sort key is the active flag, end time, and sub id                                                                                 |
| gsi4pk        | string (GSI4PK) | $ms-ecommerce#pid_XXXX                                            | Partition key will be the method id                                                                                               |
| gsi4sk        | string (GSI4SK) | $sub_1#payer_XXX                                                  | Sort key is the active flag, end time, and sub id                                                                                 |
| payer         | string          | uid_ULID or oid_ULID                                              | Indicator of the payer, our User or Org Id                                                                                        |
| sid           | string          | ULID                                                              | Unique ULID for the sub                                                                                                           |
| pid           | string          | some-plan                                                         | Unique name of the Plan (id format for translation)                                                                               |
| isActive      | boolean         | true                                                              | Whether sub is active or not                                                                                                      |
| isAddon       | boolean         | false                                                             | Whether sub is for an addon                                                                                                       |
| method        | string          | code                                                              | Subscription method.                                                                                                              |
| methodCustId  | string          | uniqueId                                                          | Unique ID provided by the subscription method provider for the customer. e.g. Stripe cust ID or our payer_id if comp              |
| methodSubId   | string          | uniqueId                                                          | Unique ID provided by the subscription method provider for the recurring payment. e.g. Stripe cust ID or a ULID from us for comps |
| endDate       | number          | 1746580479                                                        | UNIX Epoch End date in S. Defaults to 2099-12-31 23:59:59                                                                         |
| createdAt     | number          | 1747398896789                                                     | UTC Unix Epoch timestamp in ms of when this entry was first created.                                                              |
| createdBy     | string          | principalResourceString                                           | ID of the user or system who created the subscription                                                                             |
| updatedAt     | ?number         | 1747398896789                                                     | UTC Unix Epoch timestamp in ms of when this entry was updated.                                                                    |
| updatedBy     | ?string         | principalResourceString                                           | ID of the user or system who cancelled the subscription                                                                           |
| cancelledAt   | ?number         | 1746580479503                                                     | UNIX Epoch Time in ms that the subscription was cancelled                                                                         |
| cancelledBy   | ?string         | principalResourceString                                           | ID of the user or system who cancelled the subscription                                                                           |
| cancelReason  | ?string         | code                                                              | Code indicating cancellation reason                                                                                               |
| \_\_edb_e\_\_ | string          | SUB                                                               | Entity Type used by ElectroDb                                                                                                     |
| \_\_edb_v\_\_ | string          | 1                                                                 | Entity Version used by ElectroDb                                                                                                  |

Valid Subscription Methods: comp, stripe, apple, google, braintree, au-optus

### Sample Objects

```json
{
 "pk": "$ms-ecommerce#sid_01jfx5nkxdw6cr4kgyjfd83ypy",
 "sk": "$sub_1",
 "createdAt": 1735072075000,
 "createdBy": "system",
 "endDate": 1766608068,
 "gsi1pk": "$ms-ecommerce#payer_uid_01jfx55tjknqvzsxwpty1xc5vx",
 "gsi1sk": "$sub_1#isactive_true#method_apple#methodcustid_legacy#methodsubid_210002020773040",
 "gsi2pk": "$ms-ecommerce#method_apple#isactive_true",
 "gsi2sk": "$sub_1#enddate_1766608068#methodcustid_legacy#methodsubid_210002020773040",
 "gsi3pk": "$ms-ecommerce#method_apple#methodcustid_legacy",
 "gsi3sk": "$sub_1#methodsubid_210002020773040",
 "gsi4pk": "$ms-ecommerce#pid_plus:watch",
 "gsi4sk": "$sub_1#payer_uid_01jfx55tjknqvzsxwpty1xc5vx",
 "isActive": true,
 "isAddon": false,
 "loadTime": 1764738443000,
 "method": "apple",
 "methodCustId": "legacy",
 "methodSubId": "210002020773040",
 "payer": "uid_01JFX55TJKNQVZSXWPTY1XC5VX",
 "pid": "plus:watch",
 "purgeAction": "DELETE_PROD",
 "sid": "01JFX5NKXDW6CR4KGYJFD83YPY",
 "updatedAt": 1735072075000,
 "updatedBy": "system",
 "__edb_e__": "SUB",
 "__edb_v__": "1"
}
```

Approximate Item size: 1.1K
