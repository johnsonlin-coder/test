# Auth Microservice (ms-auth) Single Table Schema

Data model for Authentication functionality

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                   |
| ---------------------- | --------------------------------------- |
| Name                   | ms-auth-{{envId}}-**auth**Table{{hash}} |
| Indexes                | gsi1                                    |
| TTL                    | expiresAt                               |
| Deletion Protection    | Production Only                         |
| Point in time recovery | Yes                                     |
| Streams                | None                                    |
| Encrypted              | Yes - spacetalk-app                     |

### Global Table

| Setting                | Value                                         |
| ---------------------- | --------------------------------------------- |
| Name                   | ms-auth-{{envId}}-**authGlobal**Table{{hash}} |
| Indexes                | gsi1                                          |
| TTL                    | expiresAt                                     |
| Deletion Protection    | Production Only                               |
| Point in time recovery | Yes                                           |
| Streams                | None                                          |
| Encrypted              | Yes - spacetalk-app                           |
| Entities stored        | account, verification, session                |

::include{file=./ms-auth/ms-auth-account.md}

::include{file=./ms-auth/ms-auth-link.md}

::include{file=./ms-auth/ms-auth-verification.md}

::include{file=./ms-auth/ms-auth-session.md}
