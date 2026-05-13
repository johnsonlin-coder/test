# Care Microservice (ms-care) Single Table Schema

Data model for Care related functionality such as monitoring services and alert events

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                   |
| ---------------------- | --------------------------------------- |
| Name                   | ms-care-{{envId}}-**care**Table{{hash}} |
| Indexes                | gsi1, gsi2                              |
| TTL                    | expiresAt                               |
| Deletion Protection    | Production Only                         |
| Point in time recovery | Yes                                     |
| Streams                | None                                    |
| Encrypted              | Yes - spacetalk-app                     |

### Global Table

| Setting                | Value                                         |
| ---------------------- | --------------------------------------------- |
| Name                   | ms-care-{{envId}}-**careGlobal**Table{{hash}} |
| Indexes                | gsi1                                          |
| TTL                    | expiresAt                                     |
| Deletion Protection    | Production Only                               |
| Point in time recovery | Yes                                           |
| Streams                | None                                          |
| Encrypted              | Yes - spacetalk-app                           |
| Entities stored        | monitor                                       |

::include{file=./ms-care/ms-care-alert.md}

::include{file=./ms-care/ms-care-emergency-contacts.md}

::include{file=./ms-care/ms-care-monitor.md}

::include{file=./ms-care/ms-care-monitored-users.md}
