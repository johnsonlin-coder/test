## Service connections

```mermaid
---
config:
  theme: base
---
flowchart LR
    all-services(("ALL SERVICES"))
    ms-audit
    ms-auth
    ms-graph
    ms-outbound

    ms-ecommerce 
    ms-device 
    ms-sensors 
    ms-location 
    ms-engagement 
    ms-goals 
    ms-wellness 
    ms-health-ai 
    ms-care 
    ms-mobile 


    all-services--message-->ms-audit
    all-services--message-->ms-outbound
    ms-engagement--read-->all-services
    all-services--read-->ms-graph

    
    ms-care--read-->ms-graph
    ms-ecommerce--invoke-->ms-graph
    ms-mobile--invoke-->ms-ecommerce
    ms-mobile--invoke-->ms-graph

    ms-auth--read,invoke-->ms-graph

    ms-sensors--write-->ms-location
    ms-sensors--write-->ms-device
    ms-sensors--write-->ms-wellness

    ms-location--message-->ms-care
    ms-device--message-->ms-care
    ms-wellness--message-->ms-care
    ms-wellness--message-->ms-goals
    ms-goals--invoke-->ms-wellness

    ms-health-ai--??-->ms-wellness

    style all-services fill:#C0D684

```
