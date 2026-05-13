# Graph Microservice (ms-graph) Single Table Schema

Data model for the core system graph inclusive of users, groups and organisations. Also covers other system metadata such as feature flags.

## Contents

[[_TOC_]]

::include{file=./common.md}

## Specific Table Config for this service

### Regional Tables

| Setting                | Value                                     |
| ---------------------- | ----------------------------------------- |
| Name                   | ms-graph-{{envId}}-**graph**Table{{hash}} |
| Indexes                | gsi1                                      |
| TTL                    | expiresAt                                 |
| Deletion Protection    | Production Only                           |
| Point in time recovery | Yes                                       |
| Streams                | None                                      |
| Encrypted              | Yes - spacetalk-app                       |

### Global Table

| Setting                | Value                                                   |
| ---------------------- | ------------------------------------------------------- |
| Name                   | ms-graph-{{envId}}-**graphGlobal**Table{{hash}}         |
| Indexes                | gsi1                                                    |
| TTL                    | expiresAt                                               |
| Deletion Protection    | Production Only                                         |
| Point in time recovery | Yes                                                     |
| Streams                | None                                                    |
| Encrypted              | Yes - spacetalk-app                                     |
| Entities stored        | domain, access-request, external-ids, invites, features, delegation, group, member, organisation, contact |

::include{file=./ms-graph/ms-graph-user.md}

::include{file=./ms-graph/ms-graph-external-ids.md}

::include{file=./ms-graph/ms-graph-organisation.md}

::include{file=./ms-graph/ms-graph-domain.md}

::include{file=./ms-graph/ms-graph-group.md}

::include{file=./ms-graph/ms-graph-member.md}

::include{file=./ms-graph/ms-graph-invite.md}

::include{file=./ms-graph/ms-graph-delegation.md}

::include{file=./ms-graph/ms-graph-contact.md}

::include{file=./ms-graph/ms-graph-access-request.md}

::include{file=./ms-graph/ms-graph-feature.md}
