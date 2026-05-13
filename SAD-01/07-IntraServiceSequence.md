# Intra-service Sequence Diagrams

## Client To Function

The below sequence diagram describes the communication from a client through to a final Lambda function via API Gateway, describing how AWS Web Application Firewall and Authorisers are used in the process.

**Client request to Global API Endpoint**
```mermaid
sequenceDiagram
    title Client Request to Global API endpoint
    Client->>+Route 53: DNS Lookup
    Route 53->>-Client: DNS response
    Client->>+Global Accelerator: Connect
    Global Accelerator->>+ELB: Proxy to nearest region
    ELB->>+WAF: Check request
    WAF-->>-ELB: Allow or Block
    alt WAF Blocked
        ELB->>+Client: 403
    else WAF Allowed
        ELB->>+API Gateway: Forward
        alt auth token not cached
            API Gateway->>+Auth Microservice: Call Authoriser Lambda
            Auth Microservice-->>-API Gateway: Authorisation policy
        end
        alt is not authorised
            API Gateway->>ELB: 403
        else is authorised
            API Gateway->>+Microservice Service: Call Lambda
            Microservice Service->>-API Gateway: Send response
            API Gateway-->>-ELB: 200
        end
            ELB->>-Client: Send response
    end
```

&nbsp;

**Client request to Regional API Endpoint**

```mermaid
sequenceDiagram
    title Client Request to Regional API endpoint
    
    Client->>+Route 53: DNS Lookup
    Route 53->>-Client: DNS response
    Client->>+NLB: Connect
    NLB->>+ELB: Forward
    ELB->>+WAF: Check request
    WAF-->>-ELB: Allow or Block
    alt WAF Blocked
        ELB->>+Client: 403
    else WAF Allowed
        ELB->>+API Gateway: Forward
        alt auth token not cached
            API Gateway->>+Auth Microservice: Call Authoriser Lambda
            Auth Microservice-->>-API Gateway: Authorisation policy
        end
        alt is not authorised
            API Gateway->>ELB: 403
        else is authorised
            API Gateway->>+Microservice Service: Call Lambda
            Microservice Service->>-API Gateway: Send response
            API Gateway-->>-ELB: 200
        end
            ELB->>-Client: Send response
    end
```
