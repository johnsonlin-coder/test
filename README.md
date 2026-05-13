# Spacetalk Platform Architecture Design

[[_TOC_]]

# Software Architecture Documents

| Document                                            | Scope                                             |
| --------------------------------------------------- | ------------------------------------------------- |
| [Requirements](./Requirements.md)                   | Requirements for spacetalk platform and products. |
| [SAD-01: Spacetalk Platform](./SAD-01/00-SAD-01.md) | Architecture for the overall spacetalk platform.  |
| [File Storage](./file-storage/file-storage.md)      | File Storage approach for the spacetalk platform. |

# Platform Services Design Documents

| ID  | Service                 | Repo                                                                                            | Specification                     | Data Model                                  |
| --- | ----------------------- | ----------------------------------------------------------------------------------------------- | --------------------------------- | ------------------------------------------- |
| 100 | Microservice Common Lib | [ms-common](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-common)         | TSPEC-100                         | N/A                                         |
| 101 | Audit Microservice      | [ms-audit](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-audit)           | TSPEC-101                         | [Data Model](./data-model/ms-audit.md)      |
| 102 | Graph Microservice      | [ms-graph](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-graph)           | TSPEC-102                         | [Data Model](./data-model/ms-graph.md)      |
| 103 | Auth Microservice       | [ms-auth](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-auth)             | [TSPEC-103](TSPEC-103/ms-auth.md) | [Data Model](./data-model/ms-auth.md)       |
| 104 | Outbound Microservice   | [ms-outbound](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-outbound)     | TSPEC-104                         | N/A                                         |
| 105 | eCommerce Microservice  | [ms-ecommerce](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-ecommerce)   | TSPEC-105                         | [Data Model](./data-model/ms-ecommerce.md)  |
| 106 | Location Microservice   | [ms-location](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-location)     | TSPEC-106                         | [Data Model](./data-model/ms-location.md)   |
| 107 | Device Microservice     | [ms-device](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-device)         | TSPEC-107                         | [Data Model](./data-model/ms-device.md)     |
| 108 | Sensor Microservice     | [ms-sensor](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-sensor)         | TSPEC-108                         | N/A                                         |
| 109 | Mobile Microservice     | [ms-mobile](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-mobile)         | TSPEC-109                         | [Data Model](./data-model/ms-mobile.md)     |
| 110 | Care Microservice       | [ms-care](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-care)             | TSPEC-110                         | [Data Model](./data-model/ms-care.md)       |
| 111 | Engagement Microservice | [ms-engagement](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-engagement) | TSPEC-111                         | [Data Model](./data-model/ms-engagement.md) |
| 112 | Wellness Microservice   | [ms-wellness](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-wellness)     | TSPEC-112                         | [Data Model](./data-model/ms-wellness.md)   |
| 113 | Health AI Microservice  | [ms-health-ai](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-health-ai)   | TSPEC-113                         | [Data Model](./data-model/ms-health-ai.md)  |
| 114 | Goal Microservice       | [ms-goals](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-goal)            | TSPEC-114                         | [Data Model](./data-model/ms-goal.md)       |
| 115 | Comms Microservice      | [ms-comms](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-comms)           | TSPEC-115                         | [Data Model](./data-model/ms-comms.md)      |

# Platform UI Design Documents

| ID  | Service        | Repo                                                                          | Specification |
| --- | -------------- | ----------------------------------------------------------------------------- | ------------- |
| 200 | UI Common Lib  | [ui-common](https://gitlab.cloud.spacetalk.co/product/platform/UI/ui-common)  | TSPEC-200     |
| 201 | Web App UI     | [ui-common](https://gitlab.cloud.spacetalk.co/product/platform/UI/ui-web)     | TSPEC-201     |
| 202 | Mobile App     | [ui-common](https://gitlab.cloud.spacetalk.co/product/platform/UI/ui-mobile)  | TSPEC-202     |
| 203 | Web App UI PoC | [ui-common](https://gitlab.cloud.spacetalk.co/product/platform/UI/ui-web-poc) | TSPEC-203     |

# Documentation Templates

| Document                                               | Description                                                          |
| ------------------------------------------------------ | -------------------------------------------------------------------- |
| [TSPEC Enhanced](./templates/TSPEC-ENHANCED/README.md) | Template for Technical Specifications and prompts to help draft them |
