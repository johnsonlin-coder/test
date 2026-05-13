## Entity: Domain

Organisation domain name claims - used for SSO.

ElectroDB Entity ID: domain

### Patterns

Should support the following access patterns:

| Access Patterns     | Table/GSI | Operation  | Key Condition                                                  | Filter | Notes |
| ------------------- | --------- | ---------- | -------------------------------------------------------------- | ------ | ----- |
| Get verified domain | GSI1      | Query      | PK: $ms-graph#domain_domainname<br>SK: $domain_1#verified_true | \-     | \-    |
| Get org domains     | Table     | Query      | PK: $ms-graph#oid_ULID<br>SK: begins with $domain_1            | \-     | \-    |
| Set domain verified | Table     | UpdateItem | PK: $ms-graph#oid_ULID<br>SK: $domain_1#domain_domainname      | \-     | \-    |


### Schema

| field         | type            | format                      | Description                                                                              |
| ------------- | --------------- | --------------------------- | ---------------------------------------------------------------------------------------- |
| pk            | string (PK)     | $ms-graph#oid_ULID          | Partition key will be the org id                                                         |
| sk            | string (SK)     | $domain_1#domain_domainname | Sort key is the domain name                                                              |
| gsi1pk        | string (GSI1PK) | $ms-graph#domain_domainname | GSI1 Partition key will be the domain name                                               |
| gsi1sk        | string (GSI1SK) | $domain_1#verified_true     | Sort key is the verified status                                                          |
| domain        | string          | example.com                 | Unique Domain name. Include regex /^(?:[\da-z](?:[\da-z-]{0,61}[\da-z])?\.)+[a-z]{2,}$/i |
| tenant        | string          | AU/EU/US                    | The orgs tenanted region                                                                 |
| oid           | string          | ULID                        | Unique org Id (ULID based)                                                               |
| verified      | boolean         | true                        | Whether domain is verified or not                                                        |
| createdAt     | number          | 1747398896789               | UTC Unix Epoch timestamp in ms of when this entry was first created.                     |
| updatedAt     | ?number         | 1747398896789               | UTC Unix Epoch timestamp in ms of when this entry was last updated.                      |
| \_\_edb_e\_\_ | string          | domain                      | Entity Type used by ElectroDb                                                            |
| \_\_edb_v\_\_ | string          | 1                           | Entity Version used by ElectroDb                                                         |

### Sample Object

```json
{
  "pk": "$ms-graph#oid_01jw6b927mt1x0gcn50xbcsgvx",
  "sk": "$domain_1#domain_example.com",
  "gsi1pk": "$ms-graph#domain_example.com",
  "gsi1sk": "$domain_1#verified_true",
  "domain": "example.com",
  "tenant": "AU",
  "oid": "01JW6B927MT1X0GCN50XBCSGVX",
  "verified": true,
  "createdAt": 1746580479503,
  "updatedAt": 1746580479503,
  "__edb_e__": "DOMAIN",
  "__edb_v__": "1"
}
```

Approximate Item Size: 0.4 KB
