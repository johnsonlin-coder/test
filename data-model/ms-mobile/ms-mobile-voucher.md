## Entity: Voucher

Used to store mobile network voucher offers

ElectroDB Entity ID: voucher

### Patterns

Should support the following access patterns:

| Access Patterns             | Table/GSI | Operation  | Key Condition                                                        | Filter | Notes |
| --------------------------- | --------- | ---------- | -------------------------------------------------------------------- | ------ | ----- |
| Claim voucher               | Table     | UpdateItem | PK: $ms-mobile#type_CODE<br>SK: $voucher_1#ofid_ULID#code_CODE       | -      | -     |
| Get unused voucher for user | GSI1      | Query      | PK: $ms-mobile#uid_ULID<br>SK: begins with $voucher_1#claimed_false  | -      | -     |
| Get unused voucher by offer | GSI2      | Query      | PK: $ms-mobile#ofid_ULID<br>SK: begins with $voucher_1#claimed_false | -      | -     |
| Create vouchers             | Table     | BatchWrite | PK: $ms-mobile#type_CODE<br>SK: $voucher_1#ofid_ULID#code_CODE       | -      | -     |

### Schema

| field         | type            | format                                      | Description                                                                     |
| ------------- | --------------- | ------------------------------------------- | ------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-mobile#type_CODE                        | Partition key will be the voucher type .                                        |
| sk            | string (SK)     | $voucher_1#ofid_ULID#code_CODE              | Sort key is just the offer id and code                                          |
| gsi1pk        | string (GSI1PK) | $ms-mobile#uid_ULID                         | GSI1 Partition key will be the unique User ID                                   |
| gsi1sk        | string (GSI1SK) | $voucher_1#claimed_true#ofid_ULID#code_CODE | Sort key is just the offer id and voucher code                                  |
| gsi2pk        | string (GSI2PK) | $ms-mobile#ofid_ULID                        | GSI2 Partition key will be the offer ID                                         |
| gsi2sk        | string (GSI2SK) | $voucher_1#claimed_true#code_CODE           | Sort key is just the offer id and voucher code                                  |
| type          | string          | code                                        | Voucher Type                                                                    |
| ofid          | string          | ULID                                        | The offer to which this voucher relates                                         |
| code          | string          | HASH                                        | Voucher Code (hashed?)                                                          |
| claimed       | boolean         | false                                       | Voucher used yet?                                                               |
| uid           | ?string         | ULID                                        | The user who claimed the voucher                                                |
| createdAt     | number          | 1747398896789                               | UTC Unix Epoch timestamp in ms of when this entry was first created.            |
| createdBy     | string          | principalResourceString                     | ID of the user or system who created the subscription                           |
| updatedAt     | ?number         | 1747398896789                               | UTC Unix Epoch timestamp in ms of when this entry was updated.                  |
| updatedBy     | ?string         | principalResourceString                     | ID of the user or system who cancelled the subscription                         |
| expiresAt     | ?number         | 1747398896                                  | UTC Unix Epoch timestamp in s of when this entry should expire. Set after claim |
| \_\_edb_e\_\_ | string          | VOUCHER                                     | Entity Type used by ElectroDb                                                   |
| \_\_edb_v\_\_ | string          | 1                                           | Entity Version used by ElectroDb                                                |

Valid voucher types are:

- au-tiab-first-period-paid

### Sample Object

```json
{
  "pk": "$ms-mobile#type_au-tiab-first-period-paid",
  "sk": "$voucher_1#ofid_01jwj2k41ennzhhrb51k076p9g#code_6546fsdfsfsf98s",
  "gsi1pk": "$ms-mobile#uid_01jw6b927mt1x0gcn50xbcsgvx",
  "gsi1sk": "$voucher_1#claimed_true#ofid_01jwj2k41ennzhhrb51k076p9g#code_6546fsdfsfsf98s",
  "gsi2pk": "$ms-mobile#ofid_01jwj2k41ennzhhrb51k076p9g",
  "gsi2sk": "$voucher_1#claimed_true#code_6546fsdfsfsf98s",
  "type": "au-tiab-first-period-paid",
  "ofid": "ofid_01JWJ2K41ENNZHHRB51K076P9G",
  "code": "6546fsdfsfsf98s",
  "claimed": true,
  "uid": "01JW6B927MT1X0GCN50XBCSGVX",
  "createdAt": 1746580479503,
  "createdBy": "user:01JWJ2CDK5N0ABQT1R7HAM4AJH",
  "updatedAt": 1746580479503,
  "updatedBy": "user:01JWJ2CDK5N0ABQT1R7HAM4AJH",
  "__edb_e__": "VOUCHER",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.8 KB
