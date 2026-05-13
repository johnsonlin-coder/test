# Overview

This document sets out the architecture of the Spacetalk Platform (the platform) software system. The platform is a cloud-based application constructed of microservices that provides the core platform upon which Spacetalk products are delivered.

The platform has been designed to ensure strict partitioning of user and organisation data. This ensures that data is kept private can only be accessed by those with appropriate access to that information. Similarly organisation level data is partioned to ensure no innapropriate data access.

Users may be a member of multiple organisations, and have general application access e.g. A care wroker may have access to groups beloning to their organisation but also to their own personal groups.

The platform is designed to be highly available with redundancy within a specific datacentre region, as well as ensuring sovereignty of health and personal data to a specific jurisdiction, where required.

The platform consists of two key components, user interfaces (UI), and the service layer (consisting of microservices).

Each of these components can be decomposed into multiple individual software items. These software items will be either:

- a standalone web-based user interface (to be statically hosted)
- a standalone mobile app user interface (to be deployed via the Android or iOS App stores)
- a standalone Microservice (to be deployed in the service layer)
- a library of common code / software for use in one of more of the UI Packages or Microservices

Software items for both the UI and the service layer have been identified in this document.

## What capabilities does it provide?

The platform provides core services for all Spacetalk offerings such as:

- User Interface
- Common architectural components including
  - Cache
  - Outbound messaging
  - Application security controls
- Identity and Access Management (including Multi-Factor Authentication)
- Audit trail
- User Account Management, providing individual users the ability to:
  - Update their authentication details
  - Review their audit trail events
  - The ability to switch between organisations to which the user has access.
- Integration Services
  - Facilitating secure third-party system communication with the platform
- Notification Services
  - Automated emails and alerts
- Organisation Management, providing the ability for clinical institutions to:
  - Manage and invite users to access their instance
  - Manage and issue API keys for interacting with Spacetalk REST services.
  - Review audit trail logs for their organisation
  - Manage billing
- System Management, providing Spacetalk support staff to:
  - Manage users across the platform
  - Review audit trail events across the platform
  - Gain access to an organisation instance
  - Turn on/off features for various regional jurisdictions
- Integration configuration management
  - Configuration details for integrations

## What information does it manage?

The platform acts as a source of truth for the following information:

- System Configuration Data including:
  - User Account Information
  - Hashed secrets (e.g. passwords and API access tokens)
  - Organisation Profile information including:
    - role based access control assignments for users
    - product access for organisations
  - Enabled features
  - Integration configuration
  - User alert subscriptions
- System Monitoring Data
  - Log data from the various services
  - Audit trail data from the various services and products provided on the platform.

## What products are available on the platform

Various products will be developed and made available via the platform. Currently these are:

1. Spacetalk App

## End user documentation

User interface documentation will be documented in our public facing support centre and provided to customers.

Public facing services exposed via the Service Layer APIs and not restricted solely to Spacetalk admin roles will be documented using the OpenAPI specification and made available as part of our [Public API documentation]() **Link TBC**.

Other API endpoints will be documented using the OpenAPI specification and made available as part of our [internal API documentation]() **Link TBC**.
