# Architecture Design
## Architectural and technical requirements

This document addresses the following architectural and technical requirements...

| ID | Title |
| --- | --- |
| STP-DI-1.1 | All software components shall be deployed using a multi-region approach in production environments. |
| STP-DI-1.2 | Alerts will issue to support teams when the software becomes unresponsive. |
| STP-DI-1.3 | Spacetalk Platform will use a stateless design approach ensuring no loss of functionality during new releases. |
| STP-DI-1.4 | All data storage will have point in time recovery available for at least 30 days. |
| STP-DI-1.5 | Upon release of a new version of a service the new service will be immediately available for use on all endpoints. |
| STP-DI-1.6 | Spacetalk Platform will be subject to our SOC2 controls. |
| STP-DI-1.7 | All API Endpoints will be protected by AWS Web Application Firewall with appropriate rules. |
| STP-DI-1.8 | All UI Endpoints will be protected by AWS Web Application Firewall with appropriate rules. |
| STP-DI-1.9 | The software will encrypt all data in transit and at rest. |
| STP-DI-1.10 | Access to the software’s production environment will be restricted to approved staff who have completed Security training. |
| STP-DI-1.11 | All customer data stored by the software will be partitioned on general-public or organisation basis. |
| STP-DI-1.12 | The software will be subject to expert third party penetration testing at least annually. |
| STP-DI-1.13 | The software will use only AWS Services compliant with HIPAA for data storage and processing. |
| STP-DI-1.14 | Cloud Platform UI will be delivered using a Content Distribution Network. |
| STP-DI-1.14 | The UI will have no external dependencies that could block access if not available. |
| STP-DI-1.14 | Upon release of a new version of the UI, the content distribution network cache will be cleared automatically, making the new UI immediately available. |
| STP-DI-1.14 | Caching of HTML and JavaScript files on the users browser will be prevented. |
| STP-DI-1.14 | Caching of images and non-application files on the users browser can be for up to 24 hours. |

## Architectural principles

To meet the system requirements, the following architectural principles are set:

- This cloud-based Software as a Service (**SaaS**) will be developed to the standard expected of a Software as a Medical Device (**SaMD**) to facilitate future health use cases.
- The platform will be delivered using a **Microservice** architecture, leveraging **Serverless** design concepts to improve the segregation of various **Software Items** to support risk mitigation controls.
- Microservices will be deployed using AWS Lambda where possible
- The software items of the system will be built in line with our secure development guidance as outlined in our [SDLC](https://spacetalkco.sharepoint.com/SitePages/SDLC.aspx)
- Architecture for production environments will be designed to be highly available (HA) ensuring all components of the system are redundant and fault tolerant, either through the use of:
  - AWS global or regional HA services, or...
  - Ensuring services are deployed to at least 2 availability zones within a region
- The system will be made available in a multi-region mode to ensure high availability and high performance through low-latency communication with users.
- Infrastructure and system configuration will be managed as code ensuring appropriate change controls and systems state management.

## Infrastructure components

The following infrastructure components are approved to use in the delivery of the platform:

| Provider | Type | Purpose |
| --- | --- | --- |
| Self-Managed (hosted in our AWS Management account) | Gitlab | CI / CD system to manage, test, security scan and build source code. Also manages the deployment of services into segregated Dev, Staging and Production environments. |
| AWS | API Gateway | Provides the core API endpoints for both direct and user interface communication with backend micro-services. API Gateway facilitates scalable handling of HTTPS calls providing capabilities such as caching, authorisation management, request verification, and response handling. |
| AWS | AWS Lambda | Serverless function runtime for all micro services. Spacetalk products and services are the culmination of multiple micro services (e.g., Audit, Authentication, Outbound comms). Each micro service may consist of multiple lambda functions, providing API exposed and internal only capabilities. |
| AWS | Dynamo DB | Provides a durable highly redundant data store (NoSQL Database) for micro services to persist and access data relevant to their service. |
| AWS | ElastiCache (Valkey) | Provides a highly performant in-memory caching layer allowing micro services to access a central cache of data as opposed to making multiple calls to Dynamo DB. |
| AWS | S3 | Provides storage of static HTML assets related to our User Interface.  Also provides persisted storage for user content. |
| AWS | CloudFront | Provides a Content Delivery Network capability to serve up the user interface in a highly performant way globally to end users. |
| AWS | Web Application  Firewall | Provides firewall protection in front of CloudFront, Elastic Load Balancers and API Gateway ensuring strong security mechanisms protect our services. |
| AWS | SNS and SQS | Provides internal message routing (SNS) and queue handling (SQS) for communication between micro services. SNS is also used for push notifications to mobile apps. |
| AWS | Simple Email, Service | Used to send emails to end users from the application. |
| AWS | Elastic Container Service | Used to host docker containers running various microservices. |
| AWS | Various Services, including VPC, Route 53, Elastic Load Balancing, Global Accelerator | Various services used to configure secure and strictly segmented networking zones and routing upon which our product services exist. |
| AWS | Security Hub, Config, CloudWatch, Guard  Duty, Control Tower,  IAM, Inspector, Single Sign On, Organizations | Various security compliance and monitoring services to ensure the integrity and compliance of our AWS platform configuration. |

## Third party services

The following third party service are approved to use in the delivery of the platform:

| Provider | Type | Purpose |
| --- | --- | --- |
| Datadog | Datadog | Centralised logging and monitoring service providing observability, exploration and alerting of performance and other incidents related to the operations of our service. |
| PostHog | Analytics | Logging and monitoring of user activity in the apps. |
| Sinch | SMS | Provides the ability to send SMS notifications to end users. |
| AccuWeather | Weather Information | Provides real time weather information for users. |
| Google | GeoLocation API | Provides locations lookup services based on cell tower and wifi information. |
| Qualcomm | GeoLocation API | Provides locations lookup services based on cell tower and wifi information. |
| Branch.io | Deep linking | Provides Mobile app deep linking. |
| ipstack | Reverse IP lookup | Provides IP reverse geocoding. |