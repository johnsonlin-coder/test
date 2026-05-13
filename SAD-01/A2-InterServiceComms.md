## Appendix 2: Intra-service communication patterns

### Messaging patterns (broadcast from Microservice)

Microservices can provision a central topic for other Microservices to send messages to, e.g. the Audit Trail service has a central topic to receive audit events.

![Graphical user interface

Description automatically generated](data:image/png;base64...)

### Messaging patterns (broadcast to Microservice)

Microservices can provision a broadcast topic so other Microservices can listen for events, e.g. the global cache invalidation topic can publish events for consumption by various regions.

![Graphical user interface, application

Description automatically generated](data:image/png;base64...)

### Service invocation

Services can directly trigger other services

![Graphical user interface

Description automatically generated](data:image/png;base64...)
