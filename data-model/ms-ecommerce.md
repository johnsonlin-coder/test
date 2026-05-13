# eCommerce Microservice (ms-ecommerce) Single Table Schema

Data model for eCommerce information such as subscriptions and orders

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                             |
| ---------------------- | ------------------------------------------------- |
| Name                   | ms-ecommerce-{{envId}}-**ecommerce**Table{{hash}} |
| Indexes                | gsi1, gsi2, gsi3                                              |
| TTL                    | expiresAt                                         |
| Deletion Protection    | Production Only                                   |
| Point in time recovery | Yes                                               |
| Streams                | None                                              |
| Encrypted              | Yes - spacetalk-app                               |

### Global Table

| Setting                | Value                                                   |
| ---------------------- | ------------------------------------------------------- |
| Name                   | ms-ecommerce-{{envId}}-**ecommerceGlobal**Table{{hash}} |
| Indexes                | gsi1, gsi2                                                    |
| TTL                    | expiresAt                                               |
| Deletion Protection    | Production Only                                         |
| Point in time recovery | Yes                                                     |
| Streams                | None                                                    |
| Encrypted              | Yes - spacetalk-app                                     |
| Entities stored        | plan, order                                             |

::include{file=./ms-ecommerce/ms-ecommerce-plan.md}

::include{file=./ms-ecommerce/ms-ecommerce-subscription.md}

::include{file=./ms-ecommerce/ms-ecommerce-order.md}

::include {file=/ms-ecommerce/ms-ecommerce-entitlement.md}