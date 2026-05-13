# Mobile Microservice (ms-mobile) Single Table Schema

Data model for Spacetalk Mobile Service related entities

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                       |
| ---------------------- | ------------------------------------------- |
| Name                   | ms-mobile-{{envId}}-**mobile**Table{{hash}} |
| Indexes                | gsi1                                        |
| TTL                    | expiresAt                                   |
| Deletion Protection    | Production Only                             |
| Point in time recovery | Yes                                         |
| Streams                | None                                        |
| Encrypted              | Yes - spacetalk-app                         |

### Global Table

| Setting                | Value                                             |
| ---------------------- | ------------------------------------------------- |
| Name                   | ms-mobile-{{envId}}-**mobileGlobal**Table{{hash}} |
| Indexes                | gsi1                                              |
| TTL                    | expiresAt                                         |
| Deletion Protection    | Production Only                                   |
| Point in time recovery | Yes                                               |
| Streams                | None                                              |
| Encrypted              | Yes - spacetalk-app                               |
| Entities stored        | offer                                             |

::include{file=./ms-mobile/ms-mobile-offer.md}

::include{file=./ms-mobile/ms-mobile-task.md}

::include{file=./ms-mobile/ms-mobile-service.md}

::include{file=./ms-mobile/ms-mobile-voucher.md}

::include{file=./ms-mobile/ms-mobile-promocode.md}

::include{file=./ms-mobile/ms-mobile-order.md}
