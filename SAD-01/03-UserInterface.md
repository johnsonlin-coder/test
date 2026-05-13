# User Interface
TODO

<!-- 
   1. Key locations

|  |  |
| --- | --- |
| Name | Location |
| UI source code locations | <https://gitlab.xxxx> |

* 1. Architecture

![](data:image/png;base64...)

Figure 1 User Interface Architecture Diagram

* + 1. Overview

The architecture approach for the User Interface sees a compiled and packaged JavaScript React web application uploaded to an AWS S3 bucket.

An AWS CloudFront distribution is then used to serve that content using its global content distribution network ensuring fast browser access from anywhere in the world.

A Route 53 Configuration points an end user to the AWS CloudFront distribution when they enter the application URL in their browser.

When loaded in the user’s browser, the UI will communicate with REST APIs exposed by the Service Layer (refer *section 4 Service layer*) to facilitate all interaction with the system.

* + 1. Confidentiality

The UI is subject to our Annual External Penetration Testing exercises.

The UI will be within scope of our SOC2 and HIPAA controls.

All data will be encrypted using a customer managed Key Management Services (KMS) key both at rest (when stored in S3) and in transit:

* S3 will be configured to only allow access of files via encrypted means

An Amazon issued Secure Socket Layer (SSL) certificate (utilising SHA-256 with RSA) will be generated for each environment and used by CloudFront enable TLS1.2 and SSL encryption of traffic between end-user and CloudFront.

Access to each of the environment’s infrastructure will be restricted to specific staff roles as per our organisation access controls.

AWS Web Application Firewall is used to enforce common and best practice security rules to the User Interface to prevent Denial of Service and other abuse patterns. Depending on the environment the following firewall rules will apply:

|  |  |  |  |
| --- | --- | --- | --- |
| Ruleset | Dev | Test | Prod |
| AWS Web App Protection Rules | Yes | Yes | Yes |
| AWS IP Reputation Rules | Yes | Yes | Yes |
| Restrict to Trusted Sources:  Pen Testers  Sydney Office  VPN Users | Yes | Yes | No |

Table 1 User Interface Web Application Firewall Rules

* + 1. Integrity

Code for the UI will be managed, and version controlled in our Gitlab Source Code Management system, allowing redeployment of the UI to any previous version.

S3 is designed to provide 99.999999999% durability and 99.99% availability of objects over a given year.

* + 1. Availability

Route53, Web Application Firewall, CloudFront are globally resilient high-availability services provided and managed by AWS with strong uptime Service Level Agreements (SLAs). A failure of an entire region would not affect their operation.

S3 is a regional service provided and managed by AWS with strong uptime SLAs and high data redundancy. AWS CloudFront is configured to load the application from the Sydney region as its primary source and the Ohio region as a fallback source. If the S3 Bucket in the Sydney region were to become unavailable (e.g. caused by a region wide outage) the fallback bucket would be used.

* + 1. Multi-region configuration

The UI will be deployed into the regions listed below.

As part of the deployment pipelines, the UI will be deployed into the Sydney region and *S3 Bucket Replication* will be used to copy the application to the other regions automatically.

|  |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- |
| AWS Region | Location | short name | Dev | Test | Prod |
| ap-southeast-2 | Sydney | syd | Yes | Yes | Yes |
| us-east-2 | Ohio | ohi | No | Yes | Yes |

Table 2 User Interface Regions and environment deployments

* + 1. Scalability

Both S3 and AWS CloudFront are globally scalable services. Ensuring that we can theoretically meet all possible load demands for the UI. However, the number of requests, as well as size of data downloaded from these services directly impacts the cost of operating the UI.

AWS CloudFront provides a cost-effective way to minimize the number of requests hitting S3 by keeping cached versions of files at AWS Edge network locations.

AWS Web Application firewall will be used to limit abusive download requests that could impact our running costs.

* + 1. Performance

The UI will utilise AWS CloudFront ensuring that the end user when accessing the UI enters the AWS network at the nearest available location (edge location) to them. Ensuring the fastest possible route to the UI files to be downloaded to the browser.

If the files are not present in the local AWS CloudFront edge location cache, they will be retrieved from S3 and stored to that edge location for a specified period (refer *section 3.2.13 Caching*), making each subsequent request faster.

* + 1. Feature restrictions

The UI will upon user login, query the Service Layers Feature Flags API to determine whether to present UI components and features to the end user.

This will allow the same user interface to be deployed globally but also allow for:

* jurisdictional requirements to be satisfied by restricting access to features that are not yet regulated
* incomplete or beta features to be hidden from view.
  + 1. Time zone handling

As the application may be used by users operating across multi-time zone regions (AU, US, EU), the UI will refer to the guidance for handling the display of times in the correct time zone as specified in *Appendix C: Guidance for handling date and times across multiple time zones.*

Currently the UI will determine the time zone to use for date/time rendering by using the user’s browser locale settings.

* + 1. Language handling

The UI will determine the language which it will display using the user’s browser locale settings. Currently the application will only display US English.

* + 1. Authentication and authorisation

The UI will provide a way to interact with the authentication service to authenticate a user and retrieve a Secure Cookie.

The UI will utilise Secure Cookies to authorise all further requests to the REST APIs exposed by the Service Layer (refer *section 5.6 Authentication and Authorisation* for more information on how those cookies are exchanged). The Cookie will expire after 30 Minutes. The UI must call the Authentication Service Refresh Token Endpoint periodically to retrieve an updated Cookie.

If the Secure Cookie expires the UI will logout the user and clear any in memory data.

* + 1. Persistent storage

The UI will allow for certain display preferences to be stored as cookies on the user’s browser. No application storage will be persisted after a user’s authentication has expired.

* + 1. Caching

The UI will prevent browser level caching of any files. This will ensure the latest version is always retrieved.

Caching will be handled by AWS CloudFront. The max Time to Live (TTL) in the cache for items from S3 will be 365 days (31536000 seconds) with a default TTL of 1 day.

The AWS CloudFront cache must be invalidated after each new version deployment of the UI. Further as part of each deployment, JS file chunks will have a new hash id applied, ensuring that the browser always loads the latest index.html file which loads the latest deployed JS files.

* + 1. Logging

The UI does not generate any usage logs.

CloudFront request logging will be disabled as there is no requirement for debugging this traffic.

* + 1. Monitoring

CloudFront request basic metrics will be used to record and track the following metrics in both AWS CloudWatch and DataDog:

* Number of Requests
* Number of Errors
* Data Transferred (bytes)

Further monitoring information is also available in CloudFront about the following:

* Top referrers
* Popular files
* Usage
* Viewer Information (including browser type, version and location)
  1. Software Items

Software items for the UI will be developed using the JavaScript Language or TypeScript transpiled to JavaScript.

The React framework will be used to produce a JavaScript application that can be run in the browser.

The software items outlined in *Table 3 User Interface Software Items* comprise the UI. The various software items are included into the primary ui-platform software item for deployment to our UI hosting infrastructure.

|  |  |  |  |
| --- | --- | --- | --- |
| Software Item | Software ID | Description | Deployment Pattern |
| Platform UI | ui-platform | The core web application comprising the individual software items of the UI packages as one deployable package. | Gitlab CI pipelines are used to compile, test and deploy the code using the Serverless framework which pushes it to the appropriate S3 bucket. |
| Base UI | ui-base | Package containing all common and reusable UI components such as tables | Gitlab CI pipelines are used to compile, test and publish the code as a library on our private Gitlab NPM repository. |
| Billing UI | ui-billing | Package containing all pages and elements related to billing in the UI. |
| Icon UI | ui-fontawesome | Package containing all fontawesome icons used in the UI. |
| Common UI | ui-common | Packages containing all hooks, guards and other service interaction code used by the UI. |

Table 3 User Interface Software Items

* + 1. Safety classification

As per SOP-17 the safety classification of each software item and its cascading impact on the system has been determined as follows.

![A diagram of software components

Description automatically generated](data:image/png;base64...)

Figure 2 User Interface Software Item Safety Classification

* + 1. Inter dependencies

The previously mentioned *Figure 2 User Interface Software Item Safety Classification* diagram shows the dependencies between the UI Software Items from a build perspective.

For the UI to be operational after deployment it is contingent on the availability of all Service Layer APIs being functional.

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

SOUP is utilised in the UI software items. This includes:

Third-Party NPM Packages

Third party NPM packages are utilised as part of the operation of the Microservices. They are acquired from the official NPM Package Registry ([www.npmjs.com](http://www.npmjs.com)) and installed using the yarn package manager tool.

Specific versions of the packages are managed using package.json and yarn.lock files in the relevant ui project repository in Gitlab.

Currently the list of approved SOUP in the UI includes the following packages:

* @babel/core
* @emotion/react
* @emotion/styled
* @fortawesome/fontawesome-svg-core
* @fortawesome/react-fontawesome
* @mui/base
* @mui/lab
* @mui/material
* @mui/styled-engine-sc
* apexcharts
* date-fns
* lodash.get
* formik
* framer-motion
* i8next
* i18next-browser-languagedetector
* i18next-http-backend
* mui-tel-input
* mui-markdown
* react
* react-apexcharts
* react-date-range
* react-dom
* react-helmet-sync
* react-i8next
* react-query
* react-router
* react-router-dom
* react-helmet-async
* react-use-intercom
* simplebar-react
* styled-components
* use-persisted-state
* yup
* web-vitals

* + 1. Reusable code

Developed software code may be identified as being commonly reused across multiple UI Software Items.

The Software Item “ui-common” is the designated place for reusable code related to layouts and components to be centralised.

The Software Item “ui-base” is the designated place for reusable code related to service communication to be centralised. -->
