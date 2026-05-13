## Entity: Order

Tracks provider orders (activate, recharge, disconnect, change-sim) through their full lifecycle.


ElectroDB Entity ID: order

### Patterns

Should support the following access patterns:

| Access Patterns                       | Table/GSI | Operation  | Key Condition                                                                              | Filter | Notes                                         |
| ------------------------------------- | --------- | ---------- | ------------------------------------------------------------------------------------------ | ------ | --------------------------------------------- |
| Get order by internal ID              | Table     | GetItem    | PK: $ms-mobile#oid_ULID<br>SK: $order_1                                                    | -      | -                                             |
| Get order by provider order ID        | GSI1      | Query      | PK: $ms-mobile#provider_PROVIDER#providerOrderId_ID<br>SK: begins with $order_1            | -      | Primary webhook lookup (e.g. telflowOrderId)  |
| Get orders by service number          | GSI2      | Query      | PK: $ms-mobile#serviceNumber_NUMBER<br>SK: begins with $order_1#createdAt                  | -      | Order history for a CSN                       |
| Get orders by service ID              | GSI3      | Query      | PK: $ms-mobile#sid_ULID<br>SK: begins with $order_1#createdAt                              | -      | All orders for a given service                |
| Get orders by user ID                 | GSI4      | Query      | PK: $ms-mobile#uid_ULID<br>SK: begins with $order_1#createdAt                              | -      | All orders for a given user                   |
| Get orders by provider and step       | GSI5      | Query      | PK: $ms-mobile#provider_PROVIDER#currentStep_STEP<br>SK: begins with $order_1#createdAt    | -      | Admin: all orders at a given step             |

### Schema

| field           | type            | format                                          | Description                                                         |
|-----------------|-----------------|-------------------------------------------------|---------------------------------------------------------------------|
| pk              | string (PK)     | $ms-mobile#oid_ULID                             | Partition key is the internal order ID                              |
| sk              | string (SK)     | $order_1                                        | Sort key is the entity type                                         |
| gsi1pk          | string (GSI1PK) | $ms-mobile#provider_PROVIDER#providerOrderId_ID | GSI1 Partition key: provider + provider-assigned order ID           |
| gsi1sk          | string (GSI1SK) | $order_1                                        | GSI1 Sort key                                                       |
| gsi2pk          | string (GSI2PK) | $ms-mobile#serviceNumber_NUMBER                 | GSI2 Partition key: phone number / CSN                              |
| gsi2sk          | string (GSI2SK) | $order_1#createdAt_TIMESTAMP#oid_ULID           | GSI2 Sort key: time-ordered within a service number                 |
| gsi3pk          | string (GSI3PK) | $ms-mobile#sid_ULID                             | GSI3 Partition key: internal service ID                             |
| gsi3sk          | string (GSI3SK) | $order_1#createdAt_TIMESTAMP#oid_ULID           | GSI3 Sort key: time-ordered within a service                        |
| gsi4pk          | string (GSI4PK) | $ms-mobile#uid_ULID                             | GSI4 Partition key: user ID                                         |
| gsi4sk          | string (GSI4SK) | $order_1#createdAt_TIMESTAMP#oid_ULID           | GSI4 Sort key: time-ordered within a user                           |
| gsi5pk          | string (GSI5PK) | $ms-mobile#provider_PROVIDER#currentStep_STEP   | GSI5 Partition key: provider + current step                         |
| gsi5sk          | string (GSI5SK) | $order_1#createdAt_TIMESTAMP#oid_ULID           | GSI5 Sort key: time-ordered                                         |
| oid             | string          | ULID                                            | Internal unique order ID                                            |
| provider        | string          | au-telstra-octane                               | Provider that owns this order                                       |
| providerOrderId | ?string         | ORD000000241322                                 | Provider-assigned primary order ID (e.g. telflowOrderId for TIAB)   |
| providerCustId  | ?string         | 200003776                                       | Provider-assigned customer ID (e.g. octaneCustNo for TIAB)          |
| orderType       | string          | activate                                        | Type of order — see valid values below                              |
| uid             | string          | ULID                                            | User ID who initiated the order                                     |
| serviceNumber   | string          | 0450402844                                      | CSN / phone number associated with the order                        |
| sid             | ?string         | ULID                                            | Internal service ID once service has been created / linked          |
| allSteps        | List[string]    | [step1, step2, ...]                             | All steps for this order's workflow, determined by orderType        |
| currentStep     | string          | purchase_voucher                                | Current step in the order workflow — see valid values below         |
| artifacts       | ?Map            | {artifacts}                                     | Intermediate outputs from each step — see artifacts schema below    |
| taskIds         | List[string]    | [taskId1, taskId2]                              | Associated Task IDs (e.g. submission task, polling task)            |
| createdAt       | number          | 1747398896789                                   | UTC Unix Epoch timestamp in ms of when this entry was first created |
| createdBy       | string          | prin1747398896789cipalResourceString            | ID of the user or system that created the order                     |
| updatedAt       | ?number         |                                                 | UTC Unix Epoch timestamp in ms of when this entry was last updated  |
| updatedBy       | ?string         | principalResourceString                         | ID of the user or system that last updated the order                |
| \_\_edb_e\_\_   | string          | ORDER                                           | Entity type used by ElectroDB                                       |
| \_\_edb_v\_\_   | string          | 1                                               | Entity version used by ElectroDB                                    |

### Valid Values

**provider** — same set as Service entity:
- `au-telstra-octane`
- `us-gigs`
- `gb-gigs`

**orderType**:
- `activate`
- `recharge`
- `disconnect`
- `change-sim`


**Artifacts schema** — intermediate outputs stored per step:

| field           | type    | format           | Description                                         |
|-----------------|---------|------------------|-----------------------------------------------------|
| voucherCode     | ?string | VCH-123456       | Voucher code from purchase step                     |
| reservedCsn     | ?string | 0450402844       | CSN reserved during activation                      |
| otpData         | ?string | string           | OTP data if applicable                              |

### Sample Object (TIAB activate webhook)

```json
{
  "pk": "$ms-mobile#oid_01jwj2k41ennzhhrb51k076p9g",
  "sk": "$order_1",
  "gsi1pk": "$ms-mobile#provider_au-telstra-octane#providerorderid_ORD000000241322",
  "gsi1sk": "$order_1",
  "gsi2pk": "$ms-mobile#servicenumber_0450402844",
  "gsi2sk": "$order_1#createdat_1747398896789#oid_01jwj2k41ennzhhrb51k076p9g",
  "gsi3pk": "$ms-mobile#sid_",
  "gsi3sk": "$order_1#createdat_1747398896789#oid_01jwj2k41ennzhhrb51k076p9g",
  "gsi4pk": "$ms-mobile#uid_01k9xn9yxpq2nde1x69akp2ha1",
  "gsi4sk": "$order_1#createdat_1747398896789#oid_01jwj2k41ennzhhrb51k076p9g",
  "gsi5pk": "$ms-mobile#provider_au-telstra-octane#currentstep_awaiting_provider",
  "gsi5sk": "$order_1#createdat_1747398896789#oid_01jwj2k41ennzhhrb51k076p9g",
  "oid": "01JWJ2K41ENNZHHRB51K076P9G",
  "provider": "au-telstra-octane",
  "providerOrderId": "ORD000000241322",
  "providerCustId": "200003776",
  "orderType": "activate",
  "uid": "01K9XN9YXPQ2NDE1X69AKP2HA1",
  "serviceNumber": "0450402844",
  "sid": null,
  "currentStep": "awaiting_provider",
  "artifacts": {
    "voucherCode": "VCH-123456",
    "reservedCsn": "0450402844",
    "promoCode": "PRO-1234445"
  },
  "taskIds": ["ACT-1747398896789-abc123", "POL-1747399000000-def456"],
  "createdAt": 1747398896789,
  "createdBy": "system:tiab-webhook",
  "updatedAt": 1747398896789,
  "updatedBy": "system:tiab-webhook",
  "__edb_e__": "ORDER",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.8 KB
