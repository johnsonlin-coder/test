# Engagement Microservice (ms-engagement) Single Table Schema

Data model for Engagement related features

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                               |
| ---------------------- | --------------------------------------------------- |
| Name                   | ms-engagement-{{envId}}-**engagement**Table{{hash}} |
| Indexes                | gsi1                                                |
| TTL                    | expiresAt                                           |
| Deletion Protection    | Production Only                                     |
| Point in time recovery | Yes                                                 |
| Streams                | None                                                |
| Encrypted              | Yes - spacetalk-app                                 |

### Global Table

| Setting                | Value                                                     |
| ---------------------- | --------------------------------------------------------- |
| Name                   | ms-engagement-{{envId}}-**engagementGlobal**Table{{hash}} |
| Indexes                | gsi1                                                      |
| TTL                    | expiresAt                                                 |
| Deletion Protection    | Production Only                                           |
| Point in time recovery | Yes                                                       |
| Streams                | None                                                      |
| Encrypted              | Yes - spacetalk-app                                       |
| Entities stored        | promo, segment                                            |

::include{file=./ms-engagement/ms-engagement-journey.md}

::include{file=./ms-engagement/ms-engagement-notifications.md}

::include{file=./ms-engagement/ms-engagement-promos.md}

::include{file=./ms-engagement/ms-engagement-segments.md}

::include{file=./ms-engagement/ms-engagement-segment-members.md}
