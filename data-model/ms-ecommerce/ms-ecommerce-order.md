## Entity: Orders

Masters data relating to Customer orders
Stores come from ms-common.

ElectroDB Entity ID: order

### Patterns

Should support the following access patterns:

| Access Patterns                  | Table/GSI | Operation  | Key Condition                                                                                             | Filter | Notes |
| -------------------------------- | --------- | ---------- | --------------------------------------------------------------------------------------------------------- | ------ | ----- |
| Get all orders for user          | GSI1      | Query      | PK: $ms-ecommerce#custType_xxx#custId_ULID                                                                | -      | -     |
| Get all orders for user in range | GSI1      | Query      | PK: $ms-ecommerce#custType_xxx#custId_ULID<br>SK: between $order_1#orderId_ULID and $order_1#orderId_ULID | -      | -     |
| Get all orders in range          | GSI2      | Query      | PK: $ms-ecommerce#finquarter_FY26Q1<br>SK: between $order_1#orderId_ULID and $order_1#orderId_ULID        | -      | -     |
| Get order                        | Table     | Query      | PK: $ms-ecommerce#store_shopify SK: $order_1#storeorderid_ID                                              | -      | -     |
| Update order                     | Table     | UpdateItem | PK: $ms-ecommerce#store_shopify SK: $order_1#storeorderid_ID                                              | -      | -     |
| Create order                     | Table     | PutItem    | PK: $ms-ecommerce#store_shopify SK: $order_1#storeorderid_ID                                              | -      | -     |

### Schema

| field           | type            | format                                 | Description                                                                           |
| --------------- | --------------- | -------------------------------------- | ------------------------------------------------------------------------------------- |
| pk              | string (PK)     | $ms-ecommerce#store_STORE              | Partition key will be the store ID.                                                   |
| sk              | string (SK)     | $order_1#storeorderid_ID               | Sort key is the stores order id                                                       |
| gsi1pk          | string (GSI1PK) | $ms-ecommerce#custType_xxx#custId_ULID | Partition key will be the customer type and id                                        |
| gsi1sk          | string (GSI1SK) | $order_1#orderid_ID                    | Sort key is the order id.                                                             |
| gsi2pk          | string (GSI2PK) | $ms-ecommerce#finquarter_XXXX          | Partition key will be the Fin Year Quarter ID                                         |
| gsi2sk          | string (GSI2SK) | $order_1#orderid_ID                    | Sort key is the order id.                                                             |
<!-- | type            | string          | ORDER                                  | Data Type                                                                             | -->
| custType        | string          | code                                   | Whether order is by an org or user                                                    |
| custId          | string          | ULID                                   | Unique ULID for user or organisation                                                  |
| orderId         | string          | ULID                                   | Unique ULID indicating order creation time                                            |
| store           | string          | shopify,amazon,app                     | Indicates the source of the order                                                     |
| storeOrderId    | string          | unique id                              | Unique ID for the order provided by the store                                         |
| storeCustId     | string          | unique id                              | Unique ID for the customer provided by the store                                      |
| trackingPartner | string          | code                                   | Code indicating tracking partner e.g. dhl, ups, auspost                               |
| trackingIds     | [string]        | ["da12313"]                            | Unique IDs for tracking deliveries                                                    |
| source          | string          | code                                   | Source of the order data e.g. shopify, app, cin7                                      |
| status          | string          | code                                   | Latest order status. e.g. 1-ordered, 2-preparing, 3-shipped, 4-delivered, 5-cancelled |
| items           | List[Map]        | [{orderItem}]                          | Data object that specifies items and amounts ordered                                  |
| total           | number          | 49.99                                  | Total amount of order                                                                 |
| totalExTax      | number          | 45.99                                  | Total amount of order ex Tax                                                          |
| tax             | number          | 4.99                                   | Total amount of tax on order                                                          |
| orderCurrency   | string          | code                                   | Currency of order                                                                     |
| shippingAddress | Map             | {shippingAddress}                      | Data object that specifies shipping address                                           |
| finQuarter      | string          | FY26Q1                                 | Fin Year quarter based on AEST time of order                                          |
| createdAt       | number          | 1747398896789                          | UTC Unix Epoch timestamp in ms of when this entry was first created.                  |
| createdBy       | string          | principalResourceString                | ID of the user or system who created the subscription                                 |
| updatedAt       | ?number         | 1747398896789                          | UTC Unix Epoch timestamp in ms of when this entry was updated.                        |
| updatedBy       | ?string         | principalResourceString                | ID of the user or system who cancelled the subscription                               |
| cancelledAt     | ?number         | 1746580479503                          | UNIX Epoch Time in ms that the subscription was cancelled                             |
| cancelledBy     | ?string         | principalResourceString                | ID of the user or system who cancelled the subscription                               |
| cancelReason    | ?string         | code                                   | Code indicating cancellation reason                                                   |
| \_\_edb_e\_\_   | string          | ORDER                                  | Entity Type used by ElectroDb                                                         |
| \_\_edb_v\_\_   | string          | 1                                      | Entity Version used by ElectroDb                                                      |

Order Item schema...

| field            | type      | Description             |
| ---------------- | --------- | ----------------------- |
| sku              | string    | unique product id       |
| qty              | number    | number of units ordered |
| imeis           | ?number[] | the imeis of any products that have them, can be null |
| assignedVouchers | ?string[] | list of vouchers used   |
| unitExTax        | number    | unit ex tax price       |
| unitTax          | number    | unit tax amount         |
| unitTotal        | number    | unit total price        |

Shipping Address schema...

| field    | type    | Description        |
| -------- | ------- | ------------------ |
| name     | string  | Address name       |
| line1    | ?string | Line 1             |
| line2    | ?string | Line 2             |
| city     | ?string | City Name          |
| state    | ?string | ISO State          |
| country  | ?string | ISO Country code   |
| postcode | ?string | Postal or zip code |

### Sample Objects

```json
{
  "pk": "ms-ecommerce#order#store_shopify",
  "sk": "storeOrderId_shp312314",
  "gsi1pk": "ms-ecommerce#order#custType_user#custid_01jt2fajc1q9jkp913rhjhxx4k",
  "gsi1sk": "orderid_01jt2fajc1q9jkp913rhjhxx4k",
  "custType": "user",
  "custId": "01JT2FAJC1Q9JKP913RHJHXX4K",
  "store": "shopify",
  "storeOrderId": "shpd21414r232",
  "storeCustId": "shpd21414r232",
  "source": "cin7",
  "status": "1-ordered",
  "trackingPartner": "dhl",
  "trackingIds": ["fodsfosdjf3r42342", "AU213214sdfIE"],
  "items": [
    {
      "sku": "something-watch",
      "qty": 2,
      "imeis": [3535424234234242, 3535424234234242],
      "unitExTax": 45.89,
      "unitTax": 4.55,
      "unitTotal": 49.99
    },
    {
      "sku": "something-mobile",
      "qty": 2,
      "assignedVouchers": ["saffsdfs", "fsdfsdfsf"],
      "unitExTax": 45.89,
      "unitTax": 4.55,
      "unitTotal": 49.99
    }
  ],
  "total": 49.99,
  "totalExTax": 45.99,
  "totalTax": 5.0,
  "currency": "AUD",
  "finQuarter": "FY26Q1",
  "shippingAddress": {
    "name": "Spacetalk",
    "line1": "Level 1 60 Martin Place",
    "line2": "c/o Spaces",
    "city": "Sydney",
    "state": "NSW",
    "country": "AU"
  },
  "createdAt": 1746580479503,
  "createdBy": "system/shopify",
  "updatedAt": 1746580479503,
  "updatedBy": "system/shopify",
  "cancelledAt": 1746580479503,
  "cancelledBy": "system/shopify:fdf324r223",
  "cancelReason": "insufficient-funds"
}
```

Approximate Item size: 1.4K
