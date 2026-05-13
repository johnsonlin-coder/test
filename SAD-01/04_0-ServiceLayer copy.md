# Service Layer
TODO
<!-- 
1. Service layer
   1. Key locations

|  |  |
| --- | --- |
| Name | Location |
| Microservice source code locations | <https://
> |

* 1. Architecture

![A screenshot of a computer

Description automatically generated](data:image/png;base64...)

Figure 3 Service Layer Architecture Diagram

* + 1. Overview

The architecture approach for the Platform sees several Microservices deployed to an AWS environment.

These Microservices will consist of some functions and capabilities that are for end-user use (exposed through API Gateway) or for internal system and intra-service use only (not exposed via API gateway).

For each Microservice the common components are as follows:

* Specific software units (delivering functionality) deployed as AWS Lambda Functions
* A collection of DynamoDB tables for storage of data related to that Microservice

Additional components a Microservice may utilise can include:

* Configuration for a top-level API gateway instance
* SNS topics for broadcasting messages to other interested services (this facilitates intra service and intra function communication)
* SQS queues that will listen for events on topics and queue them for onward processing by a Lambda Function (managing load on any one service at a given time)
* SES email services used for issuing outbound emails from the platform
* SNS SMS messaging services used for issuing outbound SMS messages from the platform
* OpenSearch search index, used to provide fast access and query response to large volumes of data.

As part of the Microservice configuration AWS API Gateway will be orchestrated to expose certain Lambda functions as API endpoints.

Load Balancers and VPC endpoints for API Gateway will be utilised to front API Gateway traffic and provide Static Ingres IP addresses for use in each region. This facilitates customer requirements where they need to whitelist specific IP addresses for communication.

An AWS Global Accelerator will be established to provide a consistent endpoint for use by the User Interface for contacting the Service Layer. Global Accelerator will establish an endpoint (with static ingres IP address) that will route traffic to the nearest available region load balancer to the user to reduce latency between the end user and API Gateway.

Route 53 will be configured to point the global API URI to Global Accelerator.

Route 53 will be also configured to point region specific API URIs directly to the appropriate region load balancer, facilitating the ability for third parties to lock on to a specific regional endpoint.

An ElastiCache (Redis) instance will also be provisioned for use to improve load times for data as opposed to performing DynamoDB reads.

An OpenSearch Cluster will also be provisioned for use to improve response times to queries on certain large data sets.

Certain components (namely VPC Endpoints, Load Balancers, ElastiCache Instances, Certain lambda functions) must run within a VPC. For each environment and each region, a VPC will be configured to contain these components. Multiple availability zones will be used for high redundancy.

Where required, any outbound traffic from the platform will be routed to the internet via an Internet Gateway with static IP addresses ensuring where outbound traffic is required it can be facilitated over known static IP addresses.

* + 1. Confidentiality

The API is subject to our Annual External Penetration Testing exercises.

The Service Layer will be within scope of our SOC2 and HIPAA controls.

All data will be encrypted using a customer managed KMS key at rest (when stored in S3, DAX or DynamoDB) and in transit:

* DynamoDB encryption in transit is enabled by default
* Lambda encryption in transit is enabled by default
* ElastiCache will be configured to use a customer managed KMS key to encrypt data
* OpenSearch will be configured to use a customer managed KMS key to encrypt data

An Amazon issued SSL certificate (utilising SHA-256 with RSA) will be generated for each environment and used by API Gateway to enable TLS1.2 and SSL encryption of traffic between end-user and CloudFront.

Access to each of the environment’s infrastructure will be restricted to specific staff roles as per our organisation access controls.

AWS Web Application Firewall is used to enforce common and best practice security rules to the API to prevent Denial of Service and other abuse patterns. Depending on the environment the following firewall rules will apply:

|  |  |  |  |
| --- | --- | --- | --- |
| Ruleset | Dev | Test | Prod |
| AWS Web App Protection Rules | Yes | Yes | Yes |
| AWS IP Reputation Rules | Yes | Yes | Yes |
| Restrict to Trusted Sources:  Pen Testers  Sydney Office   VPN Users | Yes | Yes | No |

Table 4 User Interface Web Application Firewall Rules

* + 1. Integrity

Code for the Microservices will be managed, and version controlled in our Gitlab Source Code Management system, allowing redeployment of any Microservice to any previous version.

S3 is designed to provide 99.999999999% durability and 99.99% availability of objects over a given year. Data Versioning will be enabled for all S3 storage buckets, allowing recovery to any point in time for the duration specified by our corporate data retention policies.

Point-In-Time-Recovery (PITR) will be enabled for all DynamoDB tables, allowing recovery to any point in time (to the second) over the past 30 days. AWS Backups will be used to take longer term backup snapshots in line with our corporate backup policies.

Data stored in the ElastiCache Instance is for transient performance purposes only and can be lost with no material impact to the performance of the service layer.

Data stored in the OpenSearch cluster is for transient performance purposes only and can be lost with no material impact to the performance of the service layer. Services to rehydrate the index with data from DynamoDB will be provided.

Amazon SNS provides durable storage of all messages that it receives. Upon receiving a publish request, SNS stores multiple copies (to disk) of the message across multiple Availability Zones before acknowledging receipt of the request to the sender.

Amazon SQS stores all message queues and messages within a single, highly available AWS region with multiple redundant Availability Zones (AZs), so that no single computer, network, or AZ failure can make messages inaccessible. Dead Letter queues will be used to ensure instances where messages could not be delivered to the recipient service will be captured and stored for later triage.

* + 1. Availability

Route53, Web Application Firewall, Global Accelerator are globally resilient high-availability services provided and managed by AWS with strong uptime SLAs. A failure of an entire region would not affect their operation.

Our Service Layer is architected of Microservices ensuring that if one fails it does not impact the entire system.

DynamoDB is a regional service provided and managed by AWS with strong uptime SLAs and high data redundancy. Given our Multi region approach a failure of DynamoDb in a single region could be managed by disabling traffic to that region (via disablement of Load Balancer or Global Accelerator route). Global Accelerator would then route all traffic to the next available region.

The ElastiCache Instance is provisioned by us in a VPC in each region. To ensure high availability it will be provisioned across multiple Availability zones in each region to ensure no single failure of an Availability Zone affects the service. If the ElastiCache Instance becomes unavailable for any reason the Microservices using it are designed to carry on without it, however performance speeds may be impacted.

The OpenSearch Cluster is provisioned by us in a VPC in each region. To ensure high availability it will be provisioned across multiple Availability zones in each region to ensure no single failure of an Availability Zone affects the service.

Lambdas are managed as a regional service provided and managed by AWS with strong uptime SLAs and high data redundancy. If any single Lambda functions fails, AWS immediate provisions a new instance of that function. If Lambdas need to be deployed in a VPC they will be deployed in multiple availability zones to ensure resilience to networking failures.

Load Balancers and VPC Endpoints provisioned by us in a VPC in each region. To ensure high availability they will be provisioned across multiple Availability zones in each region to ensure no single failure of an Availability Zone affects the service. If either of these services becomes unavailable Global Accelerator would then route all traffic to the next available region.

Regional monitors will be configured in Datadog to monitor performance and availability of the API.

The below table outlines the number of Availability zones to be provisioned in each environment:

|  |  |  |  |
| --- | --- | --- | --- |
| Ruleset | Dev | Test | Prod |
| Availability Zones to be used in Sydney | 1 | 2 | 3 |
| Availability Zones to be used in Other Regions | 1 – only if required for cross region development. | 2 | 3 |

Table 5 Availability Zones to be used for each environment

* + 1. Multi-region configuration

The Service Layer will be deployed into the regions listed below. Regional deployments to Test and Prod environments will happen in parallel or can be staggered as required as part of the automated release process.

|  |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- |
| AWS Region | Location | short name | Dev | Test | Prod |
| ap-southeast-2 | Sydney | syd | Yes | Yes | Yes |
| us-east-2 | Ohio | ohi | Manually as required | Yes | Yes |

Table 6 Service Layer Regions and environment deployments

The Service Layer while having regional capabilities for reduced latency will act as a global service. That is calling an API endpoint from either region should have a consistent effect. To facilitate this data will be synchronised across regions using DynamoDB Global Tables unless otherwise specified in detailed design.

Special consideration must be given to the ElastiCache Instance which cannot be synchronised across regions. This service is used for Cache management. Services using the cache must consider if they need to synchronise cache data globally. If they do they must implement a method to monitor DynomoDB Table Streams for update events. These will then ensure that global table synchronisation events will trigger a local cache update in that region.

The OpenSearch Cluster must not be synchronised across regions owing to it having  PHI data. As the OpenSearch cluster is fed updates from DynamoDB stream, services that populate the index should consume from streams in all regions. This will ensure either regional or global tables will keep the service up to date.

* + 1. Scalability

Utilising serverless components such as API Gateway, Route 53, Global Accelerator, DynamoDB, Lambda, ElastiCache, SQS and SNS ensures we have access to on-demand capacity that will automatically scale.

Other services such as OpenSearch Cluster are fixed in their capacity and must be configured to increase their capacity.

However, the usage of these services is charged by usage. So, as we scale, our running cost will increase. Service cost metrics are outlined below

|  |  |
| --- | --- |
| Service | Cost Metric |
| Lambda | total milliseconds services are being used with a memory requirement multiplier |
| DynamoDB | number of and size of read/write operations  additional charges for global table replication  additional charges for additional indexes and |
| SQS/SNS/SES | number of messages processed |
| API Gateway | Number of requests processed |
| Global Accelerator | Size of data transferred |
| ElastiCache | Size of Data Stored + Number of ECPUs used.  1 ECPU = read and write of 1 kilobyte of data |
| Load Balancers | Per Hour active |
| VPC Endpoints | Per Hour active and data transferred |

Table 7 Service cost metrics

AWS Web Application firewall will be used to limit abusive requests that could impact our running costs.

Datadog will be used to monitor service usage and key throughput / runtime metrics that drive cost.

* + 1. Performance

Our system will be subject to 3 physical factors impacting performance:

|  |  |  |
| --- | --- | --- |
| Performance Factor | Impact | Mitigations |
| Distance between end-user and service layer | The further the distance the longer communication will take between end-user and our services. | We will deploy our services in multiple regions near our key customer bases as per *section 4.2.5.*  We will utilise Global Accelerator to route the user to the nearest AWS entry location (of which there are over [80 globally](https://aws.amazon.com/global-accelerator/features/)). Global Accelerator will then route them to our nearest service regions. |
| Time taken to start or scale a Lambda Function | When provisioned by AWS, each instance of a Lambda function can take upwards of a second to fully be available. This is called a cold start.  Once started a function generally will remain available (warm) for 15 minutes to process new requests before it is shut down.  A lambda function instance can handle only 1 request at a time.  Multiple requests for the same function at the same time will require multiple instances to be automatically provisioned meaning multiple cold starts creating performance impacts.  Functions also have to load some code at the start to ready themselves for operation. This is called initialisation code. | Where possible initialisation code time will be reduced to the bare minimum required for the proper functionality of the service.  For very low usages services (e.g. system admin functions) cold-starts are an acceptable performance impact.  For infrequent use services an automatic trigger of that service every 5 minutes will occur. We refer to this as a “Keep Warm” call.  For high usage services, provisioned Concurrency will be configured to keep a predefined number of instances active for use at any given time. Vastly reducing total request time.  More information at <https://aws.amazon.com/blogs/compute/operating-lambda-performance-optimization-part-1/> |
| Time taken to read/write data from persistent storage (DynamoDB) | Multiple read and write operations to DynamoDB can add many 100s of milliseconds to a service operation, slowing down overall service performance. | We will create a centralised cache Microservice for use by other services.  ElastiCache will be utilised to provide single millisecond response time and holds data within memory.  Utilisation of the Cache Microservice for recurring and regular data lookups (e.g. for organisations profiles, feature flags etc) can drastically reduce the runtime of any single lambda function.  OpenSearch will be utilised to provide fast responses to query operations on large data sets. |
| Time taken to call other Microservices | If a Microservice needs to make multiple calls to other Microservices this can slow down overall performance of any individual service request. | Central Caching should be utilised  Appropriate function concurrency provisioning should be planned as part of detailed design.  Were possible onward services interactions should be designed to be non-blocking. E.g. writing an entry to the audit trail queue should not delay responding to a user request. |

Table 8 Service Layer Performance Factors

* + 1. Intra-service communication

Communication between microservices will follow one of the below patterns. More information on patterns is available in Appendix B: Intra-service communication patterns.

|  |  |  |
| --- | --- | --- |
| Pattern | Use case | Current examples |
| Broadcast Messaging | A microservice function wishes to send a message that something has happened to other services.  This should not block or delay the operation of the initiating microservice function. | Microservices can send a message to the Audit Trail queue to have the Audit Trail service record and store the audit event.  Microservices can send emails and SMS messages by issuing a properly formatted message to the Outbound Microservice queue.  The cache service can send a message to our global cache queue to notify other regions of cache invalidations. |
| Service Invocation (RequestResponse) | A microservice function wishes to leverage the functionality of another microservice.  In this pattern the initiating microservice function will wait for the called microservice function to respond before it completes its operation. | Microservices can send a query to the feature flag microservice to determine is a functionality should be available or not.  Microservices can query, add or remove items from the Cache Microservice |
| Service Invocation (Event) | A microservice function wishes to leverage the functionality of another microservice.  In this pattern the initiating microservice does not need to wait for the called microservice function to respond before it completes its operation.  For this pattern messaging should be considered. | This pattern is not currently in use. |

Table 9 Service Layer Performance Factors

Note on the Directory:

Given the central role of the User and Organisation Directory, and to reduce latency, read operations may be allowed from various Microservices to the DynamoDB tables provisioned as part of the Directory DB Microservice (TSPEC-008) software item.

Logic and write operations are restricted to the Directory Microservice (TSPEC-009).

Note on common invocations and messaging:

For common operations that are expected to be re-used (e.g. sending of emails, audit events) helper methods will be provided in the Microservice JS Framework (TSPEC-001) to ensure consistent approaches for communication with these Microservices.

* + 1. Feature restrictions

As required by specific software items, certain functionalities may need to be restricted for operational or regulatory reasons.

In these cases, the affected service will call out to the Feature Flags microservice to determine whether to restrict functionality for a specific user request.

This will allow the same service layer to be deployed globally but also allow for:

* jurisdictional requirements to be satisfied by restricting access to features that are not yet regulated
* incomplete or beta features to be hidden from view.

A helper method for interacting with the feature flags service has been provided in the Microservice JS Framework (TSPEC-001) library.

* + 1. Time zone handling

As the application may be used by users operating across multi-time zone regions (AU, US, EU), the Service Layer will refer to the guidance for handling the storage of times in the correct UTC format as specified in *Appendix B: Intra-service communication patterns*.

All operations should be centred around UTC time.

* + 1. Language handling

The service layer will be language agnostic. Audit trail and other types of response codes should be stored as a code value (e.g. assessment-created). These codes through user documentation or the UI can be mapped to meaningful messages in the user’s local language.

For now, error messages will be in English only.

For now, where written sentences are to be sent by email or SMS, these will be in English only.

* + 1. Authentication and authorisation

Intra-service communication will be authorised and authenticated by using AWS Identity and Access Management (IAM) roles and policies.

API Gateway will allow public requests to the Authentication Microservice (TSPEC-010) to facilitate the authentication process and issue users with a Secure Cookie once correctly authenticated. (refer *section 5.6 Authentication and Authorisation f*or more information).

API Gateway traffic will authorise all other requests to protected endpoints using either a Secure Cookie or an API Access Token by calling an **Authoriser** **function**.

All requests from the UI will utilise the **core/app** API endpoints which require the Secure Cookie authorisation method.

All direct and third-party requests to the **core/vX** API endpoints require the API Access Token authorisation method.

Failure to provide a valid authorisation Secure Cookie or Token will prevent access to the requested API.

Authoriser functions will be defined to validate the provided Secure Cookie or Token and to generate an authorisation response containing information about the requesting party including roles and organisation. This information is then passed onto the requested API endpoint as additional info.

To reduce performance impact of calling the Authoriser service before every API request, API gateway will cache successful:

* Secure Cookie Authorisation: will be cached for 5 minutes, ensuring changes to users’ roles and permissions are reflected within the same time window.
* API Access Token: will be cached for 1 hour as it is unlikely to change frequently.
  + 1. Request context

Requests coming to any Microservice will be in one of the following formats:

* Internal system - for instance, microservice X calls microservice Y
* Authorised API call - For instance, user X needs to update their profile
* Public API call - For instance, user X is trying to login using their password

For internal system calls the input data will be available in the event object.

For each API request the following event information will be available in the event object:

{

    "resource": "/core/app/service\_path/{variable1}",

    "path": "/core/app/service\_path/value1",

    "httpMethod": "GET",

    "headers": {

        "Accept": "\*/\*",

        "Accept-Encoding": "gzip, deflate, br",

        "CloudFront-Forwarded-Proto": "https",

        "CloudFront-Is-Desktop-Viewer": "true",

        "CloudFront-Is-Mobile-Viewer": "false",

        "CloudFront-Is-SmartTV-Viewer": "false",

        "CloudFront-Is-Tablet-Viewer": "false",

        "CloudFront-Viewer-ASN": "16509",

        "CloudFront-Viewer-Country": "AU",

        "Cookie": "auth-device-id=xxxx; auth-token=xxxx",

        "Host": "xxxxxxxxx",

        "Postman-Token": "xxxx",

        "User-Agent": "PostmanRuntime/7.29.2",

        "Via": "xxxx.cloudfront.net (CloudFront)",

        "X-Amz-Cf-Id": "xxxx",

        "X-Amzn-Trace-Id": "xxxx",

        "X-Forwarded-For": "13.236.73.50, 70.132.29.145",

        "X-Forwarded-Port": "443",

        "X-Forwarded-Proto": "https"

    },

    "multiValueHeaders": {

        "Cookie": ["auth-device-id=xxxx; auth-token=xxxx"]

    },

    "queryStringParameters": {"global": "true"},

    "multiValueQueryStringParameters": {

        "global": ["true"]

    },

    "pathParameters": {"variable1": "value1"},

    "stageVariables": null,

    "requestContext": {

        "resourceId": "api\_gateway\_resource\_id",

        "resourcePath": "/core/app/service\_path/{variable1}",

        "httpMethod": "GET",

        "extendedRequestId": "YbophFOuywMF7uw=",

        "requestTime": "14/Sep/2022:04:12:19 +0000",

        "path": "/core/app/service\_path/value1",

        "accountId": "aws\_account\_id",

        "protocol": "HTTP/1.1",

        "stage": "dev",

        "domainPrefix": "api",

        "requestTimeEpoch": 1663128739152,

        "requestId": "UUID",

        "identity": {

            "cognitoIdentityPoolId": null,

            "accountId": null,

            "cognitoIdentityId": null,

            "caller": null,

            "sourceIp": "13.236.73.50",

            "principalOrgId": null,

            "accessKey": null,

            "cognitoAuthenticationType": null,

            "cognitoAuthenticationProvider": null,

            "userArn": null,

            "userAgent": "PostmanRuntime/7.29.2",

            "user": null

        },

        "domainName": "xxxxxxxx",

        "apiId": "api\_gateway\_id"

    },

    "body": null,

    "isBase64Encoded": false

}

For each Authorised API request the following information will also be available in the event object:

{

    "resource": "/core/app/service\_path/{variable1}",

    "path": "/core/app/service\_path/value1",

    "httpMethod": "GET",

…

    "requestContext": {

        …

        "authorizer": {

            "uid": "5f447e90-fc28-478d-8e98-a45dfdea372d",

            "sourceIp": "13.236.73.50",

            "roles": "[\"global-support\",\"global-admin\",\"org-admin\",\"es-assess\",\"es-assess-view-summary\",\"es-assess-view-results\",\"es-assess-view-input\",\"es-assess-delete\"]",

            "principalId": "5f447e90-fc28-478d-8e98-a45dfdea372d",

            "integrationLatency": 0,

            "apiTokenCall": "false",

            "currentOrg": "d5cea294-68b3-4e69-82f0-39833b5c2968",

            "currentOrgRegion": "us",

            "email": "sean.bryceland@spacetalk.co"

        },

        …

    },

    …

}

Authorised API calls will be subject to internal authorisation checks against the user’s roles and organisation. It is up to each microservice to implement appropriate authorisation controls within that microservice. E.g. Service X should only be callable by global-admin users.

Helper methods will be provided in Microservice JS Framework (TSPEC-001) to check for present roles, as well as to extract information from the request such as user ID, IP address, user agent, current organisation, current organisation region, if the call was made using an API access token or not, user roles.

* + 1. Persistent storage

Persistent storage will be provided in the platform by DynamoDB tables and as further specific in detailed design specifications.

* + 1. Database

All microservices unless, otherwise specified will use an AWS DynamoDB tables to store their data. This will be configured in the respective serverless configuration file for each Microservice.

* + 1. Data Partitioning

Data relating to any specific organisation in the platform is partitioned using the organisations unique id. Ensuring appropriate access controls can be affected to prevent data access by another organisation.

All API requests to the Service Layer will be in the context of a single authorised organisation delegate, ensuring only data for the correct organisation can be retrieved.

Data for the platform is deemed to be global as such it is not partitioned by region.

* + 1. Caching

The Cache Microservice (TSPEC-004) provides a central cache mechanism for services to store, update and remove items to an central in memory cache.

It is up to each microservice to implement appropriate caching logic. This will be specified in each Microservice technical specification. Microservices should never rely on the cache being available or having data to function. Correct usage of the cache can improve performance times for certain processes. Helper methods will be provided in Microservice JS Framework (TSPEC-001) to interact with the cache.

The Cache Microservice (TSPEC-004) provides API endpoints to allow Platform support and admin users the ability to interact with the cache via web service. Caching mechanisms are documented further in the Cache Microservice (TSPEC-004) and Microservice JS Framework (TSPEC-001) specifications.

* + 1. Audit Trail

The Audit Trail Microservice (TSPEC-005) provides a central means (via an SNS topic) to record audit events from anywhere in the platform. The service allows only for the creation of new audit events. Audit events once recorded cannot be edited read or removed.

It is up to each microservice to implement appropriate audit trail event recording relevant to that service. This will be specified in each Microservice technical specification.

Helper methods will be provided in Microservice JS Framework (TSPEC-001) to send audit events to the audit trail sns topic.

The Logs Microservice (TSPEC-012) provides read only access to the audit trail.

* + 1. Logging

Logging methods provided in Microservice JS Framework (TSPEC-001) must be used to record service log events in a format appropriate for operational monitoring.

It is up to each microservice to implement appropriate logging. All care must be taken to ensure no personal identifiable information (other than user account emails) is written to log files.

Debug logs will be disabled by default (and can be enabled via environment variable) in the test and production level environments.

All generated log events are captured in AWS CloudWatch Log Groups. Log Groups will have an expiry of 2 weeks.

All logs published to CloudWatch Log Groups will also be sent to our central log monitoring platform, Datadog, to enable operational monitoring and investigation.

After 2 weeks Datadog archives log entries to a secure S3 storage bucket.

Once in Datadog logs can be explored across environments and services to isolate wide ranging or narrow issues

![Graphical user interface

Description automatically generated with medium confidence](data:image/png;base64...)

Figure 4 Datadog Log exploration

* + 1. Monitoring

Datadog dashboards will be established to monitor for operational events, errors and alerts across our environments.

![A picture containing timeline

Description automatically generated](data:image/png;base64...)

Figure 5 Monitoring dashboard as at 14/09/22

Synthetic tests will be configured to test the availability and latency of service endpoints from various geographic regions every hour.

![Timeline

Description automatically generated](data:image/png;base64...)

Figure 6 Automated global monitoring of APIs

Alerts generated from Datadog will be issued to our Operations team Microsoft Teams channel.

* 1. Software Items

Software items for the service layer will be developed using the JavaScript Language or TypeScript transpiled to JavaScript.

The Node.js runtime will be used to orchestrate the software as standalone JavaScript services.

Each of the Software Items listed in *Table 10 Service Layer Microservice Software Items* will be treated as an individual Microservice.

|  |  |  |  |
| --- | --- | --- | --- |
| Software Item | ID | Description | Deployment Pattern |
| Outbound Microservice | ms-outbound | Provides the Outbound group of microservices, primarily used for sending messages out of Platform as email or SMS. |

Table 10 Service Layer Microservice Software Items

The software items outlined in *Table 11 Service Layer Library Software Items* are libraries that will be reused across the various Microservices.

|  |  |  |  |
| --- | --- | --- | --- |
| Software Item | ID | Description | Deployment Pattern |
| Microservice Common Layers | ms-common-layers | This software item creates a lambda layers featuring common dependencies (SOUP) used by our Microservices. | Gitlab CI pipelines are used to install all dependencies, as well as to deploy a lambda layer to the various environments using the Serverless framework. |
| Microservice JS Common Framework | ms-js-framework | Provides common JS utilities and methods for use throughout our Microservices. | Gitlab CI pipelines are used to test and publish the code as a library on our private Gitlab NPM repository. |

Table 11 Service Layer Library Software Items

* + 1. Safety classification

As per SOP-17 the safety classification of each software item and its cascading impact on the system has been determined as follows.

![A diagram of a software company

Description automatically generated with medium confidence](data:image/png;base64...)

Figure 7 Service Layer Software Item Safety Classification

* + 1. Inter dependencies

Microservices, tend to have a specific function and delegate other repetitive functions to other Microservices, ensuring the best tools are used for each job. Given the various dependencies that exists careful thought must be given to documenting the dependencies of the system both in their use, and in their deployment. The previously mentioned *Figure 7 Service Layer Software Item Safety Classification* diagram shows the dependencies between the Software Items when they are deployed and in use.

Further, *Figure 8 Service Deployment Interdependency Diagram* below outlines the specific dependencies that apply when deploying the services for the first time in each environment.

![A screenshot of a computer

Description automatically generated](data:image/png;base64...)

Figure 8 Service Deployment Interdependency Diagram

* + 1. Code versioning management

All Software Items will be versioned upon their merge into the main code branch for the respective repository. Versioning will be in line with Software Configuration controls outline in SOP-17.

The version number will be automatically appended to the *package.json* file and an appropriate git tag of the code will be made for that version.

* + 1. Code quality management

We utilise ESLint for code style and security checking. A central ESLint config file is used to ensure consistent rules used across software items.

Our common Gitlab Pipelines (refer *section 8.3 Continuous Integration and Continuous Deployment (CICD)*) will enforce the running of unit tests and code styling tests on every change to the software code.

Test failures will prevent the merging of code to the main branch (and ultimately release) of that Software Item change.

* + 1. Security vulnerability management

Our common Gitlab Pipelines (refer *section 8.3 Continuous Integration and Continuous Deployment (CICD)*) will perform static and dynamic application security testing (SAST and DAST) as well as secret detection on every change.

Dependency scans are conducted on each change to determine if any known vulnerabilities exists in utilised Software of Unknown Provenance (SOUP, also known as dependencies).

Security tests indicating Critical or High vulnerabilities will prevent the merging of code to the main branch (and ultimately release) of that Software Item change without the vulnerability being addressed or through Chief Technology Officer review.

* + 1. Software of unknown provenance (SOUP) management

SOUP is utilised in the service layer software items. This includes:

* + - 1. AWS provided services as listed under section 2.3

For AWS Services, AWS assumes responsibility for ensuring services run in a up to date, patched and supported highly available environment.

* + - 1. Third-Party NPM Packages

Third party NPM packages are utilised as part of the operation of the Microservices. They are acquired from the official NPM Package Registry ([www.npmjs.com](http://www.npmjs.com)) and installed using the yarn package manager tool.

All third-party dependencies (and thus all SOUP) are only shipped into our environments via the *ms-common-layers* software item which creates a reusable lambda layer. Specific versions of the packages are managed using *package.json* and *yarn.lock* files in the *ms-common-layers* repository.

Third party dependencies are specifically excluded from Microservice Serverless deployments to ensure small Lambda function size and provide certainty on SOUP being used.

Currently the list of approved SOUP in *ms-common-layers* is defined in the Microservice Common Layers Technical Specification (TSPEC-002). -->
