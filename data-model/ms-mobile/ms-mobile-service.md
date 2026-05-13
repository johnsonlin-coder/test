## Entity: Service

Defines an established mobile service

ElectroDB Entity ID: service

### Patterns

Should support the following access patterns:

| Access Patterns                              | Table/GSI | Operation          | Key Condition                                                                                                              | Filter | Notes |
| -------------------------------------------- | --------- | ------------------ | -------------------------------------------------------------------------------------------------------------------------- | ------ | ----- |
| Get group services                           | GIS3      | Query              | PK: $ms-mobile#gid_ULID<br>SK: begins with $service_1                                                                      | -      | -     |
| Get owning user services                     | GIS2      | Query              | PK: $ms-mobile#uid_ULID<br>SK: begins with $service_1                                                                      | -      | -     |
| Get services for user                        | GSI4      | Query              | PK: $ms-mobile#assigneduid_ULID<br>SK: begins with $service_1                                                              | -      | -     |
| Get active services                          | GSI5      | Query              | PK: $ms-mobile#telco_TELCO#isactive_true<br>SK: begins with $service_1                                                     | -      | -     |
| Get inactive services                        | GSI5      | Query              | PK: $ms-mobile#telco_TELCO#isactive_false<br>SK: begins with $service_1                                                    | -      | -     |
| Get service with expiry date in given period | GSI5      | Query              | PK: $ms-mobile#telco_TELCO#isactive_true<br>SK: betweeen $service_1#expirydate_STARTTIME and $service_1#expirydate_ENDTIME | -      | -     |
| Batch Update Data Balance                    | Table     | transactWriteItems | PK: $ms-mobile#telco_TELCO<br>SK: $service_1#sid_ULID                                                                      | -      | -     |
| Update Service                               | Table     | UpdateItem         | PK: $ms-mobile#telco_TELCO<br>SK: $service_1#sid_ULID                                                                      | -      | -     |
| Create Service                               | Table     | PutItem            | PK: $ms-mobile#telco_TELCO<br>SK: $service_1#sid_ULID                                                                      | -      | -     |

Note: refer https://medium.com/@aayappareddy/dynamodb-batch-update-multiple-items-in-a-table-6f77d5804ae2 for

### Schema

| field         | type            | format                                    | Description                                                                                                                       |
| ------------- | --------------- | ----------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-mobile#telco_TELCO                    | Partition key will be the telco                                                                                                   |
| sk            | string (SK)     | $service_1#sid_ULID                       | Sort key is just the service id                                                                                                   |
| gsi1pk        | string (GSI1PK) | $ms-mobile#telco_TELCO#telcoCustId_CUSTID | GSI1 Partition key will be the telco and their cust id                                                                            |
| gsi1sk        | string (GSI1SK) | $service_1#serviceNumber_NUMBER           | Sort key is the service number                                                                                                    |
| gsi2pk        | string (GSI2PK) | $ms-mobile#uid_ULID                       | GSI2 Partition key will be the owning user ID                                                                                     |
| gsi2sk        | string (GSI2SK) | $service_1#sid_ULID                       | Sort key is the service id                                                                                                        |
| gsi3pk        | string (GSI3PK) | $ms-mobile#gid_ULID                       | GSI3 Partition key will be the owning group ID                                                                                    |
| gsi3sk        | string (GSI3SK) | $service_1#sid_ULID                       | Sort key is the service id                                                                                                        |
| gsi4pk        | string (GSI4PK) | $ms-mobile#assigneduid_ULID               | GSI4 Partition key will be the assigned user ID                                                                                   |
| gsi4sk        | string (GSI4SK) | $service_1#sid_ULID                       | Sort key is the service id                                                                                                        |
| gsi5pk        | string (GSI5PK) | $ms-mobile#telco_TELCO#isactive_BOOL      | GSI5 Partition key will be the teclo and active status                                                                            |
| gsi5sk        | string (GSI5SK) | $service_1#expirydate_TIMESTAMP#sid_ULID  | Sort key is the expiry time and ULID                                                                                              |
| gsi6pk        | string (GSI6PK) | $ms-mobile#imsi_505015600102690           | GSI6 Partition key will be the IMSI                                                                                               |
| gsi6sk        | string (GSI6SK) | $service_1#sid_ULID                       | Sort key is the expiry time and ULID                                                                                              |
| sid           | string          | ULID                                      | Unique service id                                                                                                                 |
| status        | ?number         | MobileServiceStatus                       | The status of the mobile service                                                                                                  |
| serviceNumber | string          | +6121354646                               | Service Phone Number or if not issued the sid prefixed with @                                                                     |
| uid           | string          | ULID                                      | The user who owns the service                                                                                                     |
| gid           | ?string         | ULID                                      | The group that owns the service                                                                                                   |
| assignedUid   | string          | ULID                                      | The user who is assigned the service                                                                                              |
| imsi          | ?string         | IMSI                                      | The IMSI of the services SIM                                                                                                      |
| imei          | ?string         | IMEI                                      | Last reported IMEI for the service                                                                                                |
| country       | string          | AU                                        | ISO Country code for the service                                                                                                  |
| telco         | string          | au-telstra-octane                         | Telco ID                                                                                                                          |
| telcoCustId   | string          | 132312314                                 | Customer number assigned by Telco                                                                                                 |
| lineNumber    | ?number         | 1                                         | Telco side line number                                                                                                            |
| name          | ?string         | string                                    | Name given to the service by the customer                                                                                         |
| sim           | ?Map            | {sim}                                     | Sim details provided by telco integration                                                                                         |
| ofid          | string          | ULID                                      | Service Linked to offer                                                                                                           |
| isActive      | boolean         | true                                      | Whether the service is active                                                                                                     |
| autoRecharge  | ?boolean        | true                                      | Whether or not the service has autorecharge turned on                                                                             |
| usage         | Map             | {usage}                                   | Usage details schema                                                                                                              |
| method        | string          | code                                      | Subscription method.                                                                                                              |
| methodCustId  | ?string         | uniqueId                                  | Unique ID provided by the subscription method provider for the customer. e.g. Stripe cust ID or our payer_id if comp              |
| methodSubId   | ?string         | uniqueId                                  | Unique ID provided by the subscription method provider for the recurring payment. e.g. Stripe cust ID or a ULID from us for comps |
| lastRenewal   | ?number         | 1747398896                                | UTC Unix Epoch timestamp in s of when this service was last renewed.                                                              |
| pendingOrders | List[pendingOrder]          | List[pendingOrders]                                         | Orders that haven't been processed                                                                                                  |
| expiryDate    | number          | 1747398896                                | UTC Unix Epoch timestamp in s of when this service will expire.                                                                   |
| createdAt     | number          | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was first created.                                                              |
| createdBy     | string          | principalResourceString                   | ID of the user or system who created the subscription                                                                             |
| updatedAt     | ?number         | 1747398896789                             | UTC Unix Epoch timestamp in ms of when this entry was updated.                                                                    |
| updatedBy     | ?string         | principalResourceString                   | ID of the user or system who cancelled the subscription                                                                           |
| \_\_edb_e\_\_ | string          | SERVICE                                   | Entity Type used by ElectroDb                                                                                                     |
| \_\_edb_v\_\_ | string          | 1                                         | Entity Version used by ElectroDb                                                                                                  |

Usage Details schema

| field     | type    | format | Description                                 |
| --------- | ------- | ------ | ------------------------------------------- |
| schema    | string  | code   | Schema for rendering purposes               |
| allowance | ?number | 20     | total allowance for the plan                |
| balance   | ?number | 20     | total balance of GB the plan has left       |
| rollover  | ?number | 20     | how much of the current balance is rollover |

Sim Details schema

| field          | type    | format           | Description                  |
| -------------- | ------- | ---------------- | ---------------------------- |
| type           | string  | code             | Sim type ESIM or PhysicalSIM |
| eSimProperties | ?Map    | {eSimProperties} | Only provided for eSIMs      |
| imsi           | ?string | string           | IMSI of the sim              |

ESIM Properties schema

| field          | type       | format | Description                  |
| -------------- | ---------- | ------ | ---------------------------- |
| status         | esimstatus | code   | ready, installed, error      |
| activationCode | ?string    | string | activation code for the esim |

Pending order schema

| field         | type       | format | Description   |
| ------------- | ---------- | ------ | ------------- |
| attemptNumber | number     | number | 1             |
| enqueuedAt    | number     | number | 1764573290803 |
| operationType | string     | string | "recharge"    |

Valid schemas for usage details are:

- au-telstra-octane-1
- us-gigs-1

Valid telco ids are:

- au-telstra-octane
- us-gigs

Valid Subscription Methods are:

- gigs
- braintree
- stripe
- comp-staff

Valid Statuses are:

- 0 - Pending activation
- 1 - Active
- 2 - Disconnected
- 3 - Deactivated (expired)

### Sample Object

```json
{
 "pk": "$ms-mobile#telco_au-telstra-octane",
 "sk": "$service_1#sid_01kafrqsz7ztxw3p6dq74mx766",
 "assignedUid": "01K9XN9YXPQ2NDE1X69AKP2HA1",
 "autoRecharge": true,
 "country": "au",
 "createdAt": 1763613337579,
 "createdBy": "user:01K9XN9YXPQ2NDE1X69AKP2HA1",
 "expiryDate": 1768608000000,
 "gsi1pk": "$ms-mobile#telco_au-telstra-octane#telcocustid_200011593",
 "gsi1sk": "$service_1#servicenumber_0444094200",
 "gsi2pk": "$ms-mobile#uid_01k9xn9yxpq2nde1x69akp2ha1",
 "gsi2sk": "$service_1#sid_01kafrqsz7ztxw3p6dq74mx766",
 "gsi3pk": "$ms-mobile#gid_",
 "gsi3sk": "$service_1#sid_01kafrqsz7ztxw3p6dq74mx766",
 "gsi4pk": "$ms-mobile#assigneduid_01k9xn9yxpq2nde1x69akp2ha1",
 "gsi4sk": "$service_1#sid_01kafrqsz7ztxw3p6dq74mx766",
 "gsi5pk": "$ms-mobile#telco_au-telstra-octane#isactive_true",
 "gsi5sk": "$service_1#expirydate_1768608000000#sid_01kafrqsz7ztxw3p6dq74mx766",
 "gsi6pk": "$ms-mobile#imsi_505015667299941",
 "gsi6sk": "$service_1#sid_01kafrqsz7ztxw3p6dq74mx766",
 "imsi": "505015667299941",
 "isActive": true,
 "lastRenewal": 1766042111,
 "lineNumber": 7,
 "method": "braintree",
 "methodCustId": "200011593",
 "name": "repalce eSIm  to physical SIM -0444094200",
 "ofid": "01K4YSRZC8HSVZHQP2PKAD3ZVA",
 "pendingOrders": [
  {
   "attemptNumber": 1,
   "enqueuedAt": 1764573290803,
   "operationType": "recharge"
  }
 ],
 "serviceNumber": "0444094200",
 "sid": "01KAFRQSZ7ZTXW3P6DQ74MX766",
 "sim": {
  "imsi": "505015667299941",
  "type": "PhysicalSIM"
 },
 "status": 1,
 "telco": "au-telstra-octane",
 "telcoCustId": "200011593",
 "uid": "01K9XN9YXPQ2NDE1X69AKP2HA1",
 "updatedAt": 1766469903128,
 "updatedBy": "user:01K9XN9YXPQ2NDE1X69AKP2HA1",
 "usage": {
  "schema": "au-telstra-octane-1"
 },
 "__edb_e__": "SERVICE",
 "__edb_v__": "1"
}
```

Approximate Item Size: 1.1 KB
