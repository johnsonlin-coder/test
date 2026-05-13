# TSPEC-XXX: [Service Name] - Appendix

Refer also to the:
- [Technical Specification](TSPEC-XXX.md)
- [Function Specification](TSPEC-XXX-functions.md)
- [Table Schema](TSPEC-XXX-table-schema.md)
- [Security Considerations](TSPEC-XXX-security.md)

## Contents

[[_TOC_]]

---

# API Request/Response Examples

## Create [Entity] Request

```http
POST /api/v1/[resource] HTTP/1.1
Host: api.spacetalkwatch.com
Content-Type: application/json
Cookie: session=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
X-Request-ID: 550e8400-e29b-41d4-a716-446655440000

{
  "field1": "example value",
  "field2": 42,
  "nested": {
    "field3": true,
    "field4": "2025-10-26T12:00:00Z"
  }
}
```

### Response: 201 Created

```http
HTTP/1.1 201 Created
Content-Type: application/json
X-Request-ID: 550e8400-e29b-41d4-a716-446655440000

{
  "id": "123e4567-e89b-12d3-a456-426614174000",
  "field1": "example value",
  "field2": 42,
  "nested": {
    "field3": true,
    "field4": "2025-10-26T12:00:00Z"
  },
  "createdAt": "2025-10-26T12:00:00.000Z",
  "updatedAt": "2025-10-26T12:00:00.000Z"
}
```

### Response: 400 Bad Request (Validation Error)

```http
HTTP/1.1 400 Bad Request
Content-Type: application/json
X-Request-ID: 550e8400-e29b-41d4-a716-446655440000

{
  "error": "Validation failed",
  "details": [
    {
      "field": "field1",
      "message": "String must contain at least 1 character(s)",
      "code": "too_small"
    },
    {
      "field": "field2",
      "message": "Expected number, received string",
      "code": "invalid_type"
    }
  ]
}
```

## Get [Entity] Request

```http
GET /api/v1/[resource]/123e4567-e89b-12d3-a456-426614174000 HTTP/1.1
Host: api.spacetalkwatch.com
Cookie: session=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Response: 200 OK

```http
HTTP/1.1 200 OK
Content-Type: application/json
Cache-Control: private, max-age=60

{
  "id": "123e4567-e89b-12d3-a456-426614174000",
  "field1": "example value",
  "field2": 42,
  "nested": {
    "field3": true,
    "field4": "2025-10-26T12:00:00Z"
  },
  "createdAt": "2025-10-26T12:00:00.000Z",
  "updatedAt": "2025-10-26T12:00:00.000Z"
}
```

### Response: 404 Not Found

```http
HTTP/1.1 404 Not Found
Content-Type: application/json

{
  "error": "Resource not found"
}
```

## List [Entities] Request

```http
GET /api/v1/[resource]?limit=20&offset=0&filter=active HTTP/1.1
Host: api.spacetalkwatch.com
Cookie: session=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Response: 200 OK

```http
HTTP/1.1 200 OK
Content-Type: application/json

{
  "data": [
    {
      "id": "123e4567-e89b-12d3-a456-426614174000",
      "field1": "example value 1",
      "field2": 42,
      "createdAt": "2025-10-26T12:00:00.000Z",
      "updatedAt": "2025-10-26T12:00:00.000Z"
    },
    {
      "id": "223e4567-e89b-12d3-a456-426614174001",
      "field1": "example value 2",
      "field2": 43,
      "createdAt": "2025-10-26T12:01:00.000Z",
      "updatedAt": "2025-10-26T12:01:00.000Z"
    }
  ],
  "pagination": {
    "total": 156,
    "limit": 20,
    "offset": 0,
    "hasMore": true
  }
}
```

## Update [Entity] Request

```http
PUT /api/v1/[resource]/123e4567-e89b-12d3-a456-426614174000 HTTP/1.1
Host: api.spacetalkwatch.com
Content-Type: application/json
Cookie: session=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...

{
  "field1": "updated value",
  "field2": 100
}
```

### Response: 200 OK

```http
HTTP/1.1 200 OK
Content-Type: application/json

{
  "id": "123e4567-e89b-12d3-a456-426614174000",
  "field1": "updated value",
  "field2": 100,
  "nested": {
    "field3": true,
    "field4": "2025-10-26T12:00:00Z"
  },
  "createdAt": "2025-10-26T12:00:00.000Z",
  "updatedAt": "2025-10-26T12:05:00.000Z"
}
```

## Delete [Entity] Request

```http
DELETE /api/v1/[resource]/123e4567-e89b-12d3-a456-426614174000 HTTP/1.1
Host: api.spacetalkwatch.com
Cookie: session=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Response: 204 No Content

```http
HTTP/1.1 204 No Content
```

---

# Audit Event Schemas

## Authentication Events

### login:success (v1)

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440000",
  "eventType": "auth:login:success",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:00:00.000Z",
  "userId": "123e4567-e89b-12d3-a456-426614174000",
  "tenantId": "AU",
  "metadata": {
    "ipAddress": "203.0.113.42",
    "userAgent": "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15",
    "deviceType": "mobile",
    "appVersion": "4.5.0"
  }
}
```

### login:failure (v1)

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440001",
  "eventType": "auth:login:failure",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:01:00.000Z",
  "userId": null,
  "tenantId": null,
  "metadata": {
    "email": "user@example.com",
    "reason": "invalid_credentials",
    "ipAddress": "203.0.113.42",
    "userAgent": "Mozilla/5.0..."
  }
}
```

## Data Access Events

### [entity]:accessed (v1)

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440002",
  "eventType": "[service]:[entity]:accessed",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:02:00.000Z",
  "userId": "123e4567-e89b-12d3-a456-426614174000",
  "tenantId": "AU",
  "resource": {
    "type": "[entity]",
    "id": "223e4567-e89b-12d3-a456-426614174001"
  },
  "metadata": {
    "action": "read",
    "source": "mobile_app",
    "ipAddress": "203.0.113.42"
  }
}
```

## Data Modification Events

### [entity]:created (v1)

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440003",
  "eventType": "[service]:[entity]:created",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:03:00.000Z",
  "userId": "123e4567-e89b-12d3-a456-426614174000",
  "tenantId": "AU",
  "resource": {
    "type": "[entity]",
    "id": "323e4567-e89b-12d3-a456-426614174002"
  },
  "changes": {
    "field1": { "new": "value" },
    "field2": { "new": 42 }
  },
  "metadata": {
    "source": "web_app",
    "ipAddress": "203.0.113.42"
  }
}
```

### [entity]:updated (v1)

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440004",
  "eventType": "[service]:[entity]:updated",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:04:00.000Z",
  "userId": "123e4567-e89b-12d3-a456-426614174000",
  "tenantId": "AU",
  "resource": {
    "type": "[entity]",
    "id": "323e4567-e89b-12d3-a456-426614174002"
  },
  "changes": {
    "field1": { "old": "value", "new": "updated value" },
    "field2": { "old": 42, "new": 100 }
  },
  "metadata": {
    "source": "mobile_app",
    "ipAddress": "203.0.113.42"
  }
}
```

### [entity]:deleted (v1)

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440005",
  "eventType": "[service]:[entity]:deleted",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:05:00.000Z",
  "userId": "123e4567-e89b-12d3-a456-426614174000",
  "tenantId": "AU",
  "resource": {
    "type": "[entity]",
    "id": "323e4567-e89b-12d3-a456-426614174002"
  },
  "metadata": {
    "source": "web_app",
    "ipAddress": "203.0.113.42",
    "reason": "user_requested"
  }
}
```

---

# Event Schemas

## Internal Events (Published to SNS)

### [Entity]Created Event

```json
{
  "eventType": "[service].[entity].created",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:00:00.000Z",
  "correlationId": "550e8400-e29b-41d4-a716-446655440000",
  "source": "ms-[service]",
  "data": {
    "id": "123e4567-e89b-12d3-a456-426614174000",
    "tenantId": "AU",
    "field1": "example value",
    "field2": 42,
    "createdAt": "2025-10-26T12:00:00.000Z"
  },
  "metadata": {
    "userId": "223e4567-e89b-12d3-a456-426614174001",
    "region": "ap-southeast-2"
  }
}
```

### [Entity]Updated Event

```json
{
  "eventType": "[service].[entity].updated",
  "eventVersion": "1.0",
  "timestamp": "2025-10-26T12:05:00.000Z",
  "correlationId": "550e8400-e29b-41d4-a716-446655440001",
  "source": "ms-[service]",
  "data": {
    "id": "123e4567-e89b-12d3-a456-426614174000",
    "tenantId": "AU",
    "changes": {
      "field1": { "old": "value", "new": "updated value" },
      "field2": { "old": 42, "new": 100 }
    },
    "updatedAt": "2025-10-26T12:05:00.000Z"
  },
  "metadata": {
    "userId": "223e4567-e89b-12d3-a456-426614174001",
    "region": "ap-southeast-2"
  }
}
```

---

# Database Object Examples

## DynamoDB Item (as stored)

```json
{
  "PK": "$ms-service#id_123e4567-e89b-12d3-a456-426614174000",
  "SK": "$entity_1",
  "GSI1PK": "$ms-service#tenant_au",
  "GSI1SK": "$entity_1#createdat_2025-10-26t12:00:00.000z",
  "__edb_e__": "Entity",
  "__edb_v__": "1",
  "id": "123e4567-e89b-12d3-a456-426614174000",
  "tenantId": "AU",
  "field1": "example value",
  "field2": 42,
  "nested": {
    "field3": true,
    "field4": "2025-10-26T12:00:00Z"
  },
  "createdAt": "2025-10-26T12:00:00.000Z",
  "updatedAt": "2025-10-26T12:00:00.000Z"
}
```

---

# Error Response Examples

## Standard Error Format

All API errors follow this consistent format:

```json
{
  "error": "Human-readable error message",
  "code": "MACHINE_READABLE_CODE",
  "requestId": "550e8400-e29b-41d4-a716-446655440000",
  "details": {} // Optional additional context
}
```

## 400 Bad Request Examples

### Invalid Input Format

```json
{
  "error": "Validation failed",
  "code": "VALIDATION_ERROR",
  "requestId": "550e8400-e29b-41d4-a716-446655440000",
  "details": [
    {
      "field": "email",
      "message": "Invalid email format",
      "code": "invalid_string"
    }
  ]
}
```

### Missing Required Field

```json
{
  "error": "Missing required field: tenantId",
  "code": "MISSING_REQUIRED_FIELD",
  "requestId": "550e8400-e29b-41d4-a716-446655440001"
}
```

## 401 Unauthorized

```json
{
  "error": "Authentication required",
  "code": "UNAUTHORIZED",
  "requestId": "550e8400-e29b-41d4-a716-446655440002"
}
```

## 403 Forbidden Examples

### Insufficient Role

```json
{
  "error": "Forbidden: requires admin role",
  "code": "INSUFFICIENT_PERMISSIONS",
  "requestId": "550e8400-e29b-41d4-a716-446655440003",
  "details": {
    "requiredRole": "admin",
    "userRoles": ["user"]
  }
}
```

### Resource Access Denied

```json
{
  "error": "Access denied: you do not own this resource",
  "code": "RESOURCE_ACCESS_DENIED",
  "requestId": "550e8400-e29b-41d4-a716-446655440004"
}
```

## 404 Not Found

```json
{
  "error": "Resource not found",
  "code": "NOT_FOUND",
  "requestId": "550e8400-e29b-41d4-a716-446655440005"
}
```

## 409 Conflict

```json
{
  "error": "Resource already exists",
  "code": "RESOURCE_CONFLICT",
  "requestId": "550e8400-e29b-41d4-a716-446655440006",
  "details": {
    "existingId": "123e4567-e89b-12d3-a456-426614174000"
  }
}
```

## 422 Unprocessable Entity

```json
{
  "error": "Cannot delete resource: still in use",
  "code": "BUSINESS_RULE_VIOLATION",
  "requestId": "550e8400-e29b-41d4-a716-446655440007",
  "details": {
    "reason": "Resource has active dependencies"
  }
}
```

## 429 Too Many Requests

```json
{
  "error": "Rate limit exceeded",
  "code": "RATE_LIMIT_EXCEEDED",
  "requestId": "550e8400-e29b-41d4-a716-446655440008",
  "details": {
    "retryAfter": 60,
    "limit": 100,
    "window": "1 minute"
  }
}
```

## 500 Internal Server Error

```json
{
  "error": "Internal server error",
  "code": "INTERNAL_ERROR",
  "requestId": "550e8400-e29b-41d4-a716-446655440009"
}
```

## 503 Service Unavailable

```json
{
  "error": "Service temporarily unavailable",
  "code": "SERVICE_UNAVAILABLE",
  "requestId": "550e8400-e29b-41d4-a716-446655440010",
  "details": {
    "retryAfter": 30
  }
}
```

---

# Configuration Examples

## SST Config Snippet

```typescript
// sst.config.ts
export default $config({
  app(input) {
    return {
      name: 'ms-[service]',
      removal: input?.stage === 'prod' ? 'retain' : 'remove',
      protect: ['prod'].includes(input?.stage),
    };
  },
  async run() {
    // DynamoDB Table
    const table = new sst.aws.Dynamo('Table', {
      fields: {
        PK: 'string',
        SK: 'string',
        GSI1PK: 'string',
        GSI1SK: 'string',
      },
      primaryIndex: { hashKey: 'PK', rangeKey: 'SK' },
      globalIndexes: {
        gsi1: { hashKey: 'GSI1PK', rangeKey: 'GSI1SK' },
      },
      timeToLiveAttribute: 'expiresAt',
      stream: 'new-and-old-images', // if needed
    });

    // API Gateway
    const api = new sst.aws.ApiGatewayV2('ServiceApi');

    // Lambda Function
    api.route('POST /[resource]', {
      handler: 'src/adapters/primary/api/[entity]/create.handler',
      memory: '512 MB',
      timeout: '10 seconds',
      architecture: 'arm64',
      runtime: 'nodejs22.x',
      link: [table],
      environment: {
        TABLE_NAME: table.name,
        service_id: 'ms-[service]',
      },
    });
  },
});
```

## Environment Variables (.env example)

```bash
# Development environment
current_environment=development
aws_profile_name=dev
service_id=ms-[service]
TABLE_NAME=ms-service-dev-table-abc123
```

---

# Sequence Diagrams

## Create Entity Flow

```mermaid
sequenceDiagram
    participant Client
    participant APIGateway
    participant Lambda
    participant Authorizer
    participant DynamoDB
    participant SNS
    participant Audit

    Client->>APIGateway: POST /api/v1/resource
    APIGateway->>Authorizer: Verify JWT token
    Authorizer->>Authorizer: Validate signature
    Authorizer->>Authorizer: Check expiry
    Authorizer-->>APIGateway: User context

    APIGateway->>Lambda: Invoke with event
    Lambda->>Lambda: Parse request body
    Lambda->>Lambda: Validate with Zod schema
    Lambda->>Lambda: Check authorization (role/ownership)

    Lambda->>DynamoDB: Create entity
    DynamoDB-->>Lambda: Success

    Lambda->>SNS: Publish [Entity]Created event
    SNS-->>Lambda: Acknowledged

    Lambda->>Audit: Record audit event
    Audit-->>Lambda: Acknowledged

    Lambda-->>APIGateway: 201 Created + entity data
    APIGateway-->>Client: HTTP 201 + JSON response
```

## Event Processing Flow

```mermaid
sequenceDiagram
    participant Service1
    participant SNS
    participant SQS
    participant Lambda
    participant DynamoDB
    participant Service2

    Service1->>SNS: Publish event
    SNS->>SQS: Fan-out to queue
    SQS->>Lambda: Trigger with batch

    loop For each message
        Lambda->>Lambda: Parse event
        Lambda->>Lambda: Idempotency check
        Lambda->>DynamoDB: Process business logic
        Lambda->>Service2: Call downstream service (if needed)
    end

    Lambda-->>SQS: Delete processed messages
    note over Lambda,SQS: Failed messages remain in queue for retry
```

---

# OpenAPI Specification

## Partial Spec Example

```yaml
openapi: 3.0.0
info:
  title: [Service Name] API
  version: 1.0.0
  description: API for managing [entities]

servers:
  - url: https://api.spacetalkwatch.com/api/v1
    description: Production
  - url: https://api-stag.spacetalkwatch.com/api/v1
    description: Staging

paths:
  /[resource]:
    get:
      summary: List entities
      operationId: list[Entities]
      parameters:
        - in: query
          name: limit
          schema:
            type: integer
            minimum: 1
            maximum: 100
            default: 20
        - in: query
          name: offset
          schema:
            type: integer
            minimum: 0
            default: 0
      responses:
        '200':
          description: List of entities
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/[Entity]List'

    post:
      summary: Create entity
      operationId: create[Entity]
      requestBody:
        required: true
        content:
          application/json:
            schema:
              $ref: '#/components/schemas/Create[Entity]Request'
      responses:
        '201':
          description: Entity created
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/[Entity]'
        '400':
          $ref: '#/components/responses/BadRequest'

components:
  schemas:
    [Entity]:
      type: object
      properties:
        id:
          type: string
          format: uuid
        field1:
          type: string
        field2:
          type: integer
        createdAt:
          type: string
          format: date-time
        updatedAt:
          type: string
          format: date-time

  responses:
    BadRequest:
      description: Bad request
      content:
        application/json:
          schema:
            $ref: '#/components/schemas/Error'

  securitySchemes:
    cookieAuth:
      type: apiKey
      in: cookie
      name: session
```

---

**Last Updated**: [Date]

**Maintained By**: [Team/Individual]
