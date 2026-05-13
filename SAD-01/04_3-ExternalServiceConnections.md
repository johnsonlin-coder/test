## External service connections

```mermaid
---
config:
  theme: base
---
flowchart  LR

    subgraph "Spacetalk-Platform"
        all-services("All services")
        ms-engagement
        ms-ecommerce
        ms-location
        ms-device
        ms-mobile
        ms-auth
    end

    subgraph "Schools"
        SchoolsApp("Schools App")
    end

    subgraph "Apps"
        MobileApps("Mobile Apps")
        WebApp("Web App")
        ManagementApp("Mgmt App/CRM")
        Watches
    end

    subgraph "Purchasing Out"
        ShopifyOut("Shopify")
    end
 
    subgraph "Payment Gateway In"
        StripeIn("Stripe<br/>Future State")
        BraintreeIn("Braintree")
    end

    subgraph "Purchasing In"
        Amazon
        Optus("Optus Sub Hub")
        AppStores("App Stores")
        ShopifyIn("Shopify") 
    end

    subgraph "Logistics In"
        InvencoCin7("Invenco/Cin7")
    end

    subgraph "Data Sources"
        IP-Stack
        GoogleGeo("Google Geolocation")
        QualcommGeo("Qualcomm Geolocation")
        AccuWeather
    end
 
    subgraph "Logistics Out"
        IMEI("IMEI Lists")
    end


    subgraph "Payments Gateways Out"
        BraintreeOut("Braintree")
        StripeOut("Stripe<br/>Future State")
    end

    subgraph "Mobile Networks Global"
        Gigs
    end

    subgraph "Mobile Networks AU"
        Octane
    end

    subgraph "Customer Engagement"
        Posthog
        Klaviyo
    end


    subgraph "Monitoring"
        Firebase
        Datadog
    end

    subgraph "Data Analytics and Business Insights"
        DataLake("Data Lake House")
        DataModels("Bespoke Data Models")
        QuickSight("Quicksight Dashboards")
        Segments("Segments")
    end

    %% Incoming

    ShopifyIn--New order event-->ms-ecommerce
    Optus--New Sub-->ms-ecommerce
    Optus--Cancelled Sub-->ms-ecommerce
    AppStores--New Sub-->ms-ecommerce
    AppStores--Cancelled Sub-->ms-ecommerce
    Amazon--New order event-->ms-ecommerce

    

    StripeIn--Payment events / issues-->ms-ecommerce
    BraintreeIn--Payment events / issues-->ms-ecommerce

    Apps-->all-services
    Watches-->ms-device
    Apps--Usage Tracking-->Posthog
    MobileApps--Performance Tracking-->Firebase

    InvencoCin7--Update Device Wholesaler-->ms-device
    InvencoCin7--Dispatch event-->ms-ecommerce

    ShopifyIn--Website Login-->ms-auth
    SchoolsApp--Parent Login-->ms-auth

    %% Outgoing

    ms-location--Get User Location-->IP-Stack
    ms-location--Get Device Location-->GoogleGeo
    ms-location--Get Device Location-->QualcommGeo

    ms-device--Generate IMEIs-->IMEI
    ms-device--Get Weather-->AccuWeather

    ms-ecommerce--Create order-->ShopifyOut

    ms-mobile--Provision Service-->Octane
    ms-mobile--Check Spacetalk Mobile SIM-->Gigs

    ms-ecommerce--Setup payment-->StripeOut
    ms-ecommerce--Trigger payment-->StripeOut
    ms-ecommerce--Setup payment-->BraintreeOut
    Octane--Trigger payment-->BraintreeOut
    ms-ecommerce--Trigger payment (Future State)-->BraintreeOut

    ms-engagement--Profile Updates-->Klaviyo
    
    all-services--feature-flags-->Posthog
    all-services--Usage Tracking-->Posthog
    all-services--Logs & Metrics-->Datadog

    Posthog--Update Events-->Klaviyo

    all-services--Sync-->DataLake
    Klaviyo--Sync-->DataLake

    DataLake--Surface Insights-->QuickSight
    DataLake--Inform-->DataModels
    DataModels--Enrich-->DataLake
    QuickSight--Create New-->Segments
    Segments--Update-->Klaviyo
 
    style StripeIn fill:#E89005
    style StripeOut fill:#E89005

```