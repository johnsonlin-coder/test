# Health AI Microservice (ms-health-ai) Single Table Schema

Data model for all AI related health information. Kept separate from wellness for regulatory clarity.

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                            |
| ---------------------- | ------------------------------------------------ |
| Name                   | ms-health-ai-{{envId}}-**healthAi**Table{{hash}} |
| Indexes                | gsi1                                             |
| TTL                    | expiresAt                                        |
| Deletion Protection    | Production Only                                  |
| Point in time recovery | Yes                                              |
| Streams                | None                                             |
| Encrypted              | Yes - spacetalk-app                              |

### Global Table

No Global replications for this table

::include{file=./ms-health-ai/ms-health-ai-detection.md}
