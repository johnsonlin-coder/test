## Service tiers

```mermaid
---
config:
  theme: base
---
flowchart BT
    subgraph "Tier-1-Core-Platform"
        direction BT
        msAudit("<b>Audit Microservice</b><br>ms-audit")
        msAuth("<b>Auth Microservice</b><br>ms-auth")
        msGraph("<b>Graph Microservice</b><br>ms-graph")
        msOutbound("<b>Outbound Microservice</b><br>ms-outbound")
        msAuth-->msAudit
        msOutbound-->msGraph
        msOutbound-->msAudit
        msGraph-->msAudit
        msAuth-->msGraph
    end

    subgraph "Tier-2-Core-Business"
        direction BT
        msEcomm("<b>eCommerce Microservice</b><br>ms-ecommerce")
        msMobile("<b>Mobile Microservice</b><br>ms-mobile")
        msDevice("<b>Device Microservice</b><br>ms-device")
        msSensors("<b>Sensors Microservice</b><br>ms-sensors")
        msLocation("<b>Location Microservice</b><br>ms-location")
        msCare("<b>Care Microservice</b><br>ms-care")
        msComms("<b>Comms Microservice</b><br>ms-comms")
        msSensors --> msLocation
        msSensors --> msDevice
    end

    subgraph "Tier-3-Features"
        direction BT
        msEngagement("<b>Engagement Microservice</b><br>ms-engagement")
        msGoals("<b>Goals Microservice</b><br>ms-goals")
        msWellness("<b>Wellness Microservice</b><br>ms-wellness")
        msHealthAi("<b>Health AI Microservice</b><br>ms-health-ai")
        msHealthAi --> msWellness 
    end

    Tier-3-Features--> Tier-2-Core-Business --> Tier-1-Core-Platform
```
