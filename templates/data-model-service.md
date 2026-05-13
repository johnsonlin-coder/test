# eCommerce Microservice (ms-ecommerce) Single Table Schema

## Concepts

**principalResourceString** is one of:

- user:**ULID**/session:**sessionId**
- user:**ULID**/impsession:**sessionId**
- user:**ULID**/accesstoken:**tokenId**
- org:**ULID**/accesstoken:**sessionId**
- system

## Overall data connections and use cases

```mermaid
---
config:
  theme: base
---
flowchart LR

    classDef service fill:#4C5660,color:#ffffff
    class service,topic,queue,longTermStore service;
    classDef lambda fill:#FF6B6B,color:#ffffff
    class recordEvents lambda;
    classDef dynamo fill:#37A5E6,color:#ffffff
    class events dynamo;
```

::include{file=./common.md}

## Specific Table Config for this service

None

## Contents

[[_TOC_]]

::include{file=./ms-engagement/ms-engagement-journey.md}

::include{file=./ms-engagement/ms-engagement-notification.md}

::include{file=./ms-engagement/ms-engagement-promos.md}

::include{file=./ms-engagement/ms-engagement-segments.md}
