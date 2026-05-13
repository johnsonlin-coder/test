# TSPEC-XXX: [Service Name] - DynamoDB Table Schema

Refer also to the:
- [Technical Specification](TSPEC-XXX.md)
- [Function Specification](TSPEC-XXX-functions.md)
- [Security Considerations](TSPEC-XXX-security.md)
- [Appendix](TSPEC-XXX-appendix.md)

## Contents

[[_TOC_]]

---

# Overview

This service uses a **Single Table Design** pattern with ElectroDB for type-safe access.

## Table Information

| Property | Value |
| -------- | ----- |
| **Table Name** | `ms-[service]-{env}-[tableName]-{uniqueId}` |
| **Billing Mode** | On-Demand (Pay-per-request) |
| **Partition Key** | `PK` (String) |
| **Sort Key** | `SK` (String) |
| **GSI Count** | [X] |
| **LSI Count** | [X] or None |
| **Point-in-Time Recovery** | Enabled |
| **Encryption** | AWS KMS (`alias/spacetalk-general`) |
| **TTL Attribute** | `expiresAt` (Unix timestamp) |
| **Stream** | Enabled / Disabled |
| **Global Replication** | Yes / No |

## Replicated Regions

> Only if Global Tables are enabled

- Primary: ap-southeast-2 (Sydney)
- Secondary: eu-west-3 (Paris)
- Tertiary: us-east-2 (Ohio)

---

# ElectroDB Service Configuration

## Service Definition

```typescript
// src/adapters/secondary/dynamoDb/index.ts
import { Service } from 'electrodb';
import { DynamoDBClient } from '@aws-sdk/client-dynamodb';

const client = new DynamoDBClient({});
const table = process.env.TABLE_NAME!;

export const DynamoService = new Service(
  {
    [EntityName]Entity,
    [OtherEntity]Entity,
    // ... all entities
  },
  {
    client,
    table,
  }
);
```

---

# Entity Schemas

## [Entity Name] Entity

### Purpose

[Brief description of what this entity represents and its business purpose]

### Core Domain Entity

```typescript
// src/core/entities/[entity].ts
export interface [Entity] {
  id: string;
  tenantId: string;
  field1: string;
  field2: number;
  field3?: boolean; // Optional field
  createdAt?: string; // ISO 8601 timestamp
  updatedAt?: string;
}
```

### ElectroDB Schema

```typescript
// src/adapters/secondary/dynamoDb/entities/[entity].entity.ts
import { Entity } from 'electrodb';
import { DynamoDBClient } from '@aws-sdk/client-dynamodb';
import { SERVICE_DETAILS } from '../../../meta';

export const ENTITY_SCHEMA = {
  model: {
    entity: '[Entity]',
    version: '1',
    service: SERVICE_DETAILS.id,
  },
  attributes: {
    // Primary identifier
    id: {
      type: 'string',
      required: true,
    },

    // Tenant/Organization identifier for multi-tenancy
    tenantId: {
      type: 'string',
      required: true,
      // Validation for AU/EU/US tenants
      validate: (value: string) => {
        const validTenants = ['AU', 'EU', 'US'];
        if (!validTenants.includes(value)) {
          throw new Error(`Invalid tenant: ${value}`);
        }
      },
    },

    // Business attributes
    field1: {
      type: 'string',
      required: true,
      // Optional validation
      validate: (value: string) => {
        if (value.length > 256) {
          throw new Error('field1 exceeds max length');
        }
      },
    },

    field2: {
      type: 'number',
      required: true,
      default: 0,
    },

    field3: {
      type: 'boolean',
      required: false,
    },

    // System attributes (auto-managed)
    createdAt: {
      type: 'string',
      readOnly: true,
      required: true,
      default: () => new Date().toISOString(),
      set: () => new Date().toISOString(),
    },

    updatedAt: {
      type: 'string',
      watch: '*', // Update on any attribute change
      required: true,
      default: () => new Date().toISOString(),
      set: () => new Date().toISOString(),
    },

    // TTL for automatic deletion (Unix timestamp in seconds)
    expiresAt: {
      type: 'number',
      required: false,
    },
  },

  indexes: {
    // Primary Index: Access by ID
    byId: {
      pk: {
        field: 'PK',
        composite: ['id'],
      },
      sk: {
        field: 'SK',
        composite: [],
      },
    },

    // GSI1: Access by tenant (org)
    byTenant: {
      index: 'gsi1',
      pk: {
        field: 'GSI1PK',
        composite: ['tenantId'],
      },
      sk: {
        field: 'GSI1SK',
        composite: ['createdAt'],
      },
    },

    // Add more indexes as needed for access patterns
  },
};

// Create the entity
export const [Entity]Entity = new Entity(ENTITY_SCHEMA);

// Type-safe entity type
export type [Entity]Item = typeof [Entity]Entity['schema']['attributes'];
```

### Access Patterns

| Access Pattern | Index | Query Pattern | Example Use Case |
| -------------- | ----- | ------------- | ---------------- |
| Get [entity] by ID | Primary (byId) | `PK = $[service]#id_{id}` | Fetch single entity |
| List [entities] for tenant | GSI1 (byTenant) | `GSI1PK = $[service]#tenant_{tenantId}` | List all entities in org |
| Find [entities] created after date | GSI1 (byTenant) | `GSI1PK = $[service]#tenant_{tenantId}` AND `GSI1SK >= {date}` | Recent entities query |

### Actual Keys Stored

For an entity with:
- `id`: "user-123"
- `tenantId`: "AU"
- `createdAt`: "2025-10-26T12:00:00Z"

**Primary Index**:
- PK: `$[service]#id_user-123`
- SK: `$[entity]_1`

**GSI1**:
- GSI1PK: `$[service]#tenant_au`
- GSI1SK: `$[entity]_1#createdat_2025-10-26t12:00:00z`

### Repository Implementation

```typescript
// src/adapters/secondary/dynamoDb/repositories/[entity].repository.ts
import { [Entity]Entity } from '../entities/[entity].entity';
import { [Entity] } from '../../../core/entities/[entity]';

export class [Entity]Repository {
  constructor(
    private readonly dynamoService: Service,
    private readonly serviceId: string
  ) {}

  async create(data: [Entity]): Promise<[Entity]> {
    const result = await [Entity]Entity.create(data).go();
    return this.mapToCore(result.data);
  }

  async findById(id: string): Promise<[Entity] | null> {
    const result = await [Entity]Entity.query.byId({ id }).go();
    return result.data.length > 0 ? this.mapToCore(result.data[0]) : null;
  }

  async findByTenant(tenantId: string): Promise<[Entity][]> {
    const result = await [Entity]Entity.query.byTenant({ tenantId }).go();
    return result.data.map(this.mapToCore);
  }

  async update(id: string, updates: Partial<[Entity]>): Promise<[Entity]> {
    const result = await [Entity]Entity.update({ id }).set(updates).go();
    return this.mapToCore(result.data);
  }

  async delete(id: string): Promise<void> {
    await [Entity]Entity.delete({ id }).go();
  }

  private mapToCore(item: any): [Entity] {
    // Map ElectroDB item to core domain entity
    return {
      id: item.id,
      tenantId: item.tenantId,
      field1: item.field1,
      field2: item.field2,
      field3: item.field3,
      createdAt: item.createdAt,
      updatedAt: item.updatedAt,
    };
  }
}
```

---

## [Another Entity] Entity

[Repeat the same structure for each entity in your single table]

---

# Index Design

## Primary Index (Default)

| Attribute | Key Type | Purpose |
| --------- | -------- | ------- |
| PK | Partition Key | Entity identifier |
| SK | Sort Key | Entity type and version |

**Query Capabilities**:
- Get item by exact PK (and SK)
- Query all items with same PK prefix

## Global Secondary Index 1 (GSI1)

| Attribute | Key Type | Purpose |
| --------- | -------- | ------- |
| GSI1PK | Partition Key | Tenant/Organization grouping |
| GSI1SK | Sort Key | Sorting by creation date |

**Query Capabilities**:
- List all entities for a tenant
- Query entities created within a date range
- Sort entities by creation date

**Projection**: ALL attributes (or specify KEYS_ONLY / INCLUDE)

## Global Secondary Index 2 (GSI2)

[If applicable]

| Attribute | Key Type | Purpose |
| --------- | -------- | ------- |
| GSI2PK | Partition Key | [Purpose] |
| GSI2SK | Sort Key | [Purpose] |

---

# Data Model Diagram

```mermaid
erDiagram
    ENTITY1 ||--o{ ENTITY2 : "has many"
    ENTITY2 }o--|| ENTITY3 : "belongs to"

    ENTITY1 {
        string PK "id_[id]"
        string SK "entity_1"
        string id
        string tenantId
        string field1
        number field2
        string createdAt
        string updatedAt
    }

    ENTITY2 {
        string PK "id_[id]"
        string SK "entity_1"
        string id
        string entity1Id "FK"
        string tenantId
        string field1
    }
```

---

# Access Pattern Examples

## Example 1: Get Entity by ID

```typescript
// Query
const result = await [Entity]Entity.query.byId({ id: 'user-123' }).go();

// DynamoDB Query
{
  TableName: 'ms-service-dev-table',
  KeyConditionExpression: 'PK = :pk',
  ExpressionAttributeValues: {
    ':pk': '$service#id_user-123'
  }
}
```

## Example 2: List Entities for Tenant

```typescript
// Query
const result = await [Entity]Entity.query
  .byTenant({ tenantId: 'AU' })
  .go();

// DynamoDB Query
{
  TableName: 'ms-service-dev-table',
  IndexName: 'gsi1',
  KeyConditionExpression: 'GSI1PK = :pk',
  ExpressionAttributeValues: {
    ':pk': '$service#tenant_au'
  }
}
```

## Example 3: Conditional Update

```typescript
// Update only if version matches (optimistic locking)
const result = await [Entity]Entity.update({ id: 'user-123' })
  .set({ field1: 'new value' })
  .where((attr, op) => op.eq(attr.field2, 5))
  .go();
```

## Example 4: Batch Operations

```typescript
// Batch get multiple entities
const results = await DynamoService.entities.[Entity]
  .get([
    { id: 'user-123' },
    { id: 'user-456' },
  ])
  .go();

// Batch write (create multiple)
await DynamoService.entities.[Entity]
  .put([
    { id: 'user-123', tenantId: 'AU', field1: 'value1', field2: 1 },
    { id: 'user-456', tenantId: 'EU', field1: 'value2', field2: 2 },
  ])
  .go();
```

## Example 5: Transactions

```typescript
// Atomic transaction
await DynamoService.transaction.write([
  [Entity]Entity.create({ id: 'new-entity', ... }).commit(),
  OtherEntity.update({ id: 'related-entity' }).set({ ... }).commit(),
]).go();
```

---

# TTL Configuration

## Auto-Expiration Strategy

Entities with `expiresAt` attribute will be automatically deleted by DynamoDB.

**TTL Field**: `expiresAt` (Unix timestamp in seconds)

**Use Cases**:
- Session tokens expire after 24 hours
- Temporary verification codes expire after 15 minutes
- Cached data expires after configured TTL

**Setting TTL**:
```typescript
const expiresIn24Hours = Math.floor(Date.now() / 1000) + (24 * 60 * 60);

await [Entity]Entity.create({
  id: 'session-123',
  tenantId: 'AU',
  field1: 'value',
  expiresAt: expiresIn24Hours, // Auto-delete after 24h
}).go();
```

**Important**: TTL deletion is not immediate. Items typically expire within 48 hours of the TTL timestamp.

---

# Global Tables Configuration

> Only if using multi-region replication

## Conflict Resolution

**Strategy**: Last Writer Wins (LWW) based on `updatedAt` timestamp

**Implementation**:
- Every update sets `updatedAt` to current timestamp
- DynamoDB uses internal version vectors for conflict resolution
- Most recent update wins across regions

## Replication Lag

**Typical Latency**: < 1 second between regions

**Monitoring**: CloudWatch metric `ReplicationLatency`

**Impact**: Eventual consistency across regions (acceptable for most use cases)

---

# Data Migration

## Schema Versioning

Entity schemas include a `version` field: `version: '1'`

**Version Migration Strategy**:
1. Deploy code that can read v1 and v2
2. Run migration script to update items to v2
3. Deploy code that only reads v2
4. Remove v1 support

## Migration Scripts

Located in: `scripts/migrations/`

**Example Migration**:
```typescript
// scripts/migrations/001-add-new-field.ts
// Scan all items and add new field with default value
```

---

# Testing

## Unit Tests

**Test Repository**: `test/adapters/secondary/dynamoDb/repositories/[entity].repository.spec.ts`

**Test Strategy**:
- Use `StubbedElectrodbService` from ms-common
- Mock DynamoDB client
- Verify correct ElectroDB queries generated
- Verify data transformations

## Integration Tests

**Test Strategy**:
- Use local DynamoDB (Docker or DynamoDB Local)
- Test actual queries and indexes
- Verify access patterns work correctly

---

# Performance Considerations

## Hot Partition Avoidance

**Strategy**: Ensure PK has high cardinality
- ❌ Bad: `PK = tenantId` (few unique values)
- ✅ Good: `PK = $service#id_{uuid}` (many unique values)

## Query Optimization

- Use `query` instead of `scan` whenever possible
- Limit result sets with `.pages()` or `.limit()`
- Use sparse indexes for optional attributes
- Consider using GSIs for alternate access patterns

## Cost Optimization

- On-demand billing for unpredictable workloads
- Provisioned billing for consistent workloads
- Monitor consumed capacity and adjust accordingly

---

# Troubleshooting

## Common Issues

### Issue: "ValidationException: The provided key element does not match the schema"

**Cause**: PK or SK values don't match index definition

**Solution**: Verify ElectroDB schema matches table indexes

### Issue: Query returns no results but item exists

**Cause**: Querying wrong index or incorrect key format

**Solution**: Check GSI projection and key format

### Issue: "ProvisionedThroughputExceededException"

**Cause**: Exceeded on-demand throughput limits (rare) or provisioned capacity

**Solution**: Implement exponential backoff retry or increase provisioned capacity

---

**Last Updated**: [Date]

**Schema Version**: 1.0
