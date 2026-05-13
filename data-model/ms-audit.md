# Audit Microservice (ms-audit) Single Table Schema

Data model for Audit Trail functionality

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                     |
| ---------------------- | ----------------------------------------- |
| Name                   | ms-audit-{{envId}}-**audit**Table{{hash}} |
| Indexes                | gsi1                                      |
| TTL                    | expiresAt                                 |
| Deletion Protection    | Production Only                           |
| Point in time recovery | Yes                                       |
| Streams                | None                                      |
| Encrypted              | Yes - spacetalk-app                       |

### Global Table

No Global replications for this table

::include{file=./ms-audit/ms-audit-event.md}
