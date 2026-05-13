# Comms Microservice (ms-comms) Single Table Schema

Data model for communications between users using chat or video calling

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                     |
| ---------------------- | ----------------------------------------- |
| Name                   | ms-comms-{{envId}}-**comms**Table{{hash}} |
| Indexes                | gsi1                                      |
| TTL                    | expiresAt                                 |
| Deletion Protection    | Production Only                           |
| Point in time recovery | Yes                                       |
| Streams                | None                                      |
| Encrypted              | Yes - spacetalk-app                       |

### Global Table

No Global replications for this table

::include{file=./ms-comms/ms-comms-call-log.md}

::include{file=./ms-comms/ms-comms-chat-message.md}