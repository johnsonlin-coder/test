## Entity: Entitlement

Entitlement objects created for each Optus SubHub Subscription. 

The activation flow goes as follow: Customer intend to purchase a Subscription from Optus SubHub -> We create an EntitlementID for them (this is not activated yet). We only want to store a Subscription entity when a customer wants to actually activate that subscription. 

There will be calls to terminate/validate/activate subscriptions with a certain EntitlementId so we will need to store the ID somewhere. We used to use Cache to store the IDs, but it expires after a while and there'd be cases where a customer creates an EntitlementId, waits for a few months before actually activating them so that would not be optimal. That's why we'll be storing the EntitlementIDs in a Dynamo table with this entity.

ElectroDB Entity ID: entitlement

### Patterns

Should support the following access patterns:

| Access Patterns                          | Table/GSI | Operation  | Key Condition                                                                                             | Filter | Notes |
| ---------------------------------------- | --------- | ---------- | --------------------------------------------------------------------------------------------------------- | ------ | ----- |
| Get entitlement by merchantEntitlementId | PK        | Query      | PK: $ms-ecommerce#mei_ULID                                                                                | -      | -     |
| Get all entitlement by status            | GSI1      | Query      | PK: $ms-ecommerce#status_active                                                                           | -      | -     |
| Update entitlement                       | Table     | UpdateItem | PK: $ms-ecommerce#mei_ULID                                                                                | -      | -     |
| Create order                             | Table     | PutItem    | PK: $ms-ecommerce#mei_ULID                                                                                | -      | -     |

### Schema

| field                  | type            | format                                 | Description                                                                           |
| ---------------------- | --------------- | -------------------------------------- | ------------------------------------------------------------------------------------- |
| pk                     | string (PK)     | $ms-ecommerce#mei_ULID                 | Partition key will be the merchant entitlement ID                                     |
| sk                     | string (SK)     | $entitlement_1                         | Sort key is the type                                                                  |
| gsi1pk                 | string (GSI1PK) | $ms-ecommerce#status_active            | Partition key will be the status of the entitlement                                   |
| gsi1sk                 | string (GSI1SK) | $entitlement_1                         | Sort key is the type                                                                  |
| type                   | string          | ENTITLEMENT                            | Data Type                                                                             |
| merchantEntitlementId  | string          | ULID                                   | Unique ID of the entitlement                                                          |
| productId              | string          | string                                 | ID of the product, for now always gonna be SpacetalkKids                              |
| status                 | string          | activated/inactivated                  | Indicates the status of the entitlement                                               |
| createdAt              | number          |1747398896789                           | UTC Unix Epoch timestamp in ms of when this entry was created                         |
| activatedAt            | ?number         | 1747398896789                          | UTC Unix Epoch timestamp in ms of when this entitlementId was activated               |
| createdBy              | string          | system                                 | ID of the user or system who created the subscription                                 |
| \_\_edb_e\_\_          | string          | ENTITLEMENT                            | Entity Type used by ElectroDb                                                         |
| \_\_edb_v\_\_          | string          | 1                                      | Entity Version used by ElectroDb                                                      |


### Sample Objects

```json
{
  "pk": "$ms-ecommerce#mei_01dv7vv5nzebex9k6evqbyqnp1",
  "sk": "$entitlement_1",
  "gsi1pk": "$ms-ecommerce#status_activated",
  "gsi1sk": "$entitlement_1",
  "type": "ENTITLEMENT",
  "merchantEntitlementId": "01DV7VV5NZEBEX9K6EVQBYQNP1",
  "status": "activated",
  "createdAt": 1747398896789,
  "activatedAt": 1747399242415,
  "createdBy": "system"
}
```


