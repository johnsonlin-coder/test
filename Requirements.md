# Requirements

## Spacetalk Platform

| Status       | ID          | Description                                                                                                                                             |
| ------------ | -------------- | --- |
| :check_mark: | STP-DI-1.1  | All software components shall be deployed using a multi-region approach in production environments.                                                     |
| :check_mark: | STP-DI-1.2  | Alerts will issue to support teams when the software becomes unresponsive.                                                                              |
| :check_mark: | STP-DI-1.3  | Spacetalk Platform will use a stateless design approach ensuring no loss of functionality during new releases.                                          |
| :cross_mark: | STP-DI-1.4  | All data storage will have point in time recovery available for at least 30 days.                                                                       |
| :check_mark: | STP-DI-1.5  | Upon release of a new version of a service the new service will be immediately available for use on all endpoints.                                      |
| :check_mark: | STP-DI-1.6  | Spacetalk Platform will be subject to our SOC2 controls.                                                                                                |
| :check_mark: | STP-DI-1.7  | All API Endpoints will be protected by AWS Web Application Firewall with appropriate rules.                                                             |
| :check_mark: | STP-DI-1.8  | All UI Endpoints will be protected by AWS Web Application Firewall with appropriate rules.                                                              |
| :check_mark: | STP-DI-1.9  | The software will encrypt all data in transit and at rest.                                                                                              |
| :cross_mark: | STP-DI-1.10 | Access to the software’s production environment will be restricted to approved staff who have completed Security training.                              |
| :cross_mark: | STP-DI-1.11 | All customer data stored by the software will be partitioned on general-public or organisation basis.                                                   |
| :cross_mark: | STP-DI-1.12 | The software will be subject to expert third party penetration testing at least annually.                                                               |
| :check_mark: | STP-DI-1.13 | The software will use only AWS Services compliant with HIPAA for data storage and processing.                                                           |
| :check_mark: | STP-DI-1.14 | Cloud Platform UI will be delivered using a Content Distribution Network.                                                                               |
| :cross_mark: | STP-DI-1.14 | The UI will have no external dependencies that could block access if not available.                                                                     |
| :check_mark: | STP-DI-1.14 | Upon release of a new version of the UI, the content distribution network cache will be cleared automatically, making the new UI immediately available. |
| :cross_mark: | STP-DI-1.14 | Caching of HTML and JavaScript files on the users browser will be prevented.                                                                            |
| :cross_mark: | STP-DI-1.14 | Caching of images and non-application files on the users browser can be for up to 24 hours.                                                             |
