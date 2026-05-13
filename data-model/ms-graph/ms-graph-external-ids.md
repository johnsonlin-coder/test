## Entity: External IDs

Stores information about user external ids. Handy for quick mapping!

ElectroDB Entity ID: extid

### Patterns

Should support the following access patterns:

| Access Patterns                     | Table/GSI | Operation | Key Condition                                                               | Filter | Notes |
| ----------------------------------- | --------- | --------- | --------------------------------------------------------------------------- | ------ | ----- |
| Get external ids of type for a user | Table     | Query     | PK: $ms-graph#uid_ULID<br>SK: begins with $extid_1  #idtype_TYPE            | -      | -     |
| Get user by external id and type    | GSI1      | Query     | PK: $ms-graph#externalidtype_TYPE#externalid_ID<br>SK: begins with $extid_1 | -      | -     |
| Create External ID                  | Table     | PutItem   | PK: $ms-graph#uid_ULID<br>SK: $extid_1#externalidtype_TYPE#externalid_ID    | -      | -     |

### Schema

| field          | type            | format                                      | Description                                                                                                |
| -------------- | --------------- | ------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| pk             | string (PK)     | $ms-graph#uid_ULID                          | Partition key will be the unique User ID.                                                                  |
| sk             | string (SK)     | $extid_1#externalidtype_TYPE#externalid_ID  | Sort key is just the external id type and id                                                               |
| gsi1pk         | string (GSI1PK) | $ms-graph#externalidtype_TYPE#externalid_ID | GSI1 Partition key will be the external id type and id                                                     |
| gsi1sk         | string (GSI1SK) | $extid_1                                    | Sort key is just the type                                                                                  |
| uid            | string          | ULID                                        | The user unique id                                                                                         |
| tenant         | string          | AU/EU/US                                    | The users tenanted region                                                                                  |
| externalIdType | string          | code                                        | External ID type. ['braintree', 'legacy-st-shortuid', 'legacy-st-uid', 'octane-account', 'octane-service'] |
| externalId     | string          | ID                                          | The External ID                                                                                            |
| createdAt      | number          | 1747398896789                               | UTC Unix Epoch timestamp in ms of when this entry was first created. Read-only.                            |
| updatedAt      | ?number         | 1747398896789                               | UTC Unix Epoch timestamp in ms of when this entry was last updated.                                        |
| \_\_edb_e\_\_  | string          | EXTID                                       | Entity Type used by ElectroDb                                                                              |
| \_\_edb_v\_\_  | string          | 1                                           | Entity Version used by ElectroDb                                                                           |

External ID type will be one of:

- braintree
- legacy-st-shortuid
- legacy-st-uid
- octane-account
- octane-service
- apple-app-account-token-uuid

### Sample Object

```json
{
 "pk": "$ms-graph#uid_01k4212vr2n27vh18amzrs7wzb",
 "sk": "$extid_1#externalidtype_apple-app-account-token-uuid#externalid_14ad5beb-db3b-41a9-9815-f93d8db69608",
 "gsi1pk": "$ms-graph#externalidtype_apple-app-account-token-uuid#externalid_14ad5beb-db3b-41a9-9815-f93d8db69608",
 "gsi1sk": "$extid_1",
 "createdAt": 1759179160684,
 "externalId": "14ad5beb-db3b-41a9-9815-f93d8db69608",
 "externalIdType": "apple-app-account-token-uuid",
 "tenant": "AU",
 "uid": "01K4212VR2N27VH18AMZRS7WZB",
 "__edb_e__": "EXTID",
 "__edb_v__": "1"
}
```

Approximate Item Size: 0.4 KB
