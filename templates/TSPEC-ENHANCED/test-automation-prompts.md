# Test Automation and Quality Assurance Prompts

Specialized prompts for generating comprehensive test suites for Spacetalk microservices using Mocha, Chai, Sinon, and C8 for coverage.

## Contents

[[_TOC_]]

---

# Overview

Spacetalk's testing strategy follows the test pyramid:
- **Unit Tests**: 70% - Test individual functions, repositories, business logic
- **Integration Tests**: 20% - Test against real DynamoDB, AWS services
- **E2E Tests**: 10% - Full API flow testing

**Frameworks**:
- Mocha - Test runner
- Chai - Assertions
- Sinon - Mocks and stubs
- C8 - Code coverage
- StubbedElectrodbService - ElectroDB mocking from ms-common

**Coverage Target**: >80% overall, >90% for critical paths

---

# Test Generation Prompts

## Prompt #1: Generate Complete Repository Test Suite

### Purpose
Creates comprehensive unit tests for all ElectroDB repositories with proper mocking.

### When to Use
- New repository created
- Repository refactored
- Test coverage gaps
- Following TDD

### Prompt

```
I need you to generate comprehensive unit tests for all repositories in this microservice.

Requirements:
- Use Mocha + Chai + Sinon
- Use StubbedElectrodbService from ms-common for mocking ElectroDB
- Follow existing test patterns in test/ directory
- Test create, read, update, delete, and query operations
- Test validation errors
- Test data transformations (core entity ↔ DynamoDB item)
- Aim for >90% coverage per repository

Please analyze:

1. Repository files in src/adapters/secondary/dynamoDb/repositories/
2. Entity schemas in src/adapters/secondary/dynamoDb/entities/
3. Core entities in src/core/entities/
4. Existing test patterns in test/adapters/secondary/dynamoDb/repositories/

For EACH repository, generate a test file with:

**Test Structure**:
```typescript
import { expect } from 'chai';
import { StubbedElectrodbService, CommandType } from '@product/ms-common/dist/stub.index';
import { [Entity]Repository } from '../../../../src/adapters/secondary/dynamoDb/repositories/[entity].repository';
import { [Entity] } from '../../../../src/core/entities/[entity]';
import { [ENTITY]_SCHEMA } from '../../../../src/adapters/secondary/dynamoDb/entities/[entity].entity';

let repository: [Entity]Repository;
const fakeElectroDBService = new StubbedElectrodbService();

const setupRepository = () => {
  repository = new [Entity]Repository(fakeElectroDBService.mockedDynamoService, 'service-id');
  fakeElectroDBService.setRepository(repository, '[entity]Entity', []);
};

export const test[Entity]Repository = () => {
  describe('[Entity]Repository.create', () => {
    beforeEach(() => setupRepository());
    afterEach(() => fakeElectroDBService.reset());

    it('should create entity with valid data', async () => { /*...*/ });
    it('should throw error if missing required field', async () => { /*...*/ });
    it('should validate field constraints', async () => { /*...*/ });
    it('should set createdAt and updatedAt timestamps', async () => { /*...*/ });
  });

  describe('[Entity]Repository.findById', () => {
    // Test cases for read operations
  });

  describe('[Entity]Repository.update', () => {
    // Test cases for update operations
  });

  describe('[Entity]Repository.delete', () => {
    // Test cases for delete operations
  });

  describe('[Entity]Repository.queryByTenant', () => {
    // Test cases for query operations
  });
};
```

**Test Coverage**:
- ✅ Valid input succeeds
- ✅ Missing required fields throw BadRequestError
- ✅ Invalid values throw BadRequestError
- ✅ Correct ElectroDB query is generated
- ✅ Data transformation is correct
- ✅ Timestamps are set automatically
- ✅ Query pagination works
- ✅ Update with conditional check
- ✅ Delete operation

Please generate test files for all repositories.
```

### Expected Output
- Test file for each repository
- Complete test coverage (>90%)
- Proper use of StubbedElectrodbService
- Validation of ElectroDB queries
- Data transformation tests

### Verification Steps
```bash
# Run tests
npm run test

# Check coverage
npm run coverage

# Should see >90% coverage for repositories
```

---

## Prompt #2: Generate API Handler Test Suite

### Purpose
Creates comprehensive tests for API Lambda handlers including validation, authorization, and error cases.

### When to Use
- New API endpoint created
- Handler logic changed
- Security testing needed
- Error handling verification

### Prompt

```
I need you to generate comprehensive unit tests for API handlers in this microservice.

Requirements:
- Test all API endpoints (GET, POST, PUT, DELETE)
- Mock all dependencies (repositories, external services)
- Test authentication and authorization
- Test input validation (Zod schemas)
- Test success and error responses
- Test audit event logging
- Aim for >85% coverage

Please analyze:

1. API handlers in src/adapters/primary/api/
2. Zod schemas for validation
3. Repository dependencies
4. Authorization logic (role checks, ownership)
5. Audit event publishing

For EACH API handler, generate tests covering:

**Test Structure**:
```typescript
import { expect } from 'chai';
import sinon from 'sinon';
import { handler } from '../../../../src/adapters/primary/api/[entity]/[operation].handler';
import { [Entity]Repository } from '../../../../src/adapters/secondary/dynamoDb/repositories/[entity].repository';

describe('[Operation][Entity] Handler', () => {
  let repositoryStub: sinon.SinonStubbedInstance<[Entity]Repository>;
  let auditStub: sinon.SinonStub;

  beforeEach(() => {
    repositoryStub = sinon.createStubInstance([Entity]Repository);
    auditStub = sinon.stub();
  });

  afterEach(() => {
    sinon.restore();
  });

  describe('Success Cases', () => {
    it('should create entity with valid input', async () => {
      // Arrange
      const event = createAPIGatewayEvent({
        body: JSON.stringify({ field1: 'value', field2: 42 }),
        requestContext: { authorizer: { userId: 'user-123', roles: ['user'] } }
      });
      repositoryStub.create.resolves({ id: 'entity-123', ... });

      // Act
      const result = await handler(event, context);

      // Assert
      expect(result.statusCode).to.equal(201);
      const body = JSON.parse(result.body);
      expect(body.id).to.equal('entity-123');
      expect(repositoryStub.create.calledOnce).to.be.true;
      expect(auditStub.calledWith('entity:created')).to.be.true;
    });
  });

  describe('Validation Errors', () => {
    it('should return 400 for invalid input', async () => { /*...*/ });
    it('should return 400 for missing required field', async () => { /*...*/ });
    it('should return 400 for out-of-range value', async () => { /*...*/ });
  });

  describe('Authentication Errors', () => {
    it('should return 401 if no auth token', async () => { /*...*/ });
    it('should return 401 if invalid token', async () => { /*...*/ });
    it('should return 401 if token expired', async () => { /*...*/ });
  });

  describe('Authorization Errors', () => {
    it('should return 403 if missing required role', async () => { /*...*/ });
    it('should return 403 if accessing other user\'s resource', async () => { /*...*/ });
    it('should return 403 if feature flag disabled', async () => { /*...*/ });
  });

  describe('Business Logic Errors', () => {
    it('should return 404 if entity not found', async () => { /*...*/ });
    it('should return 409 if entity already exists', async () => { /*...*/ });
    it('should return 422 if business rule violated', async () => { /*...*/ });
  });

  describe('System Errors', () => {
    it('should return 500 if repository throws error', async () => { /*...*/ });
    it('should return 503 if external service unavailable', async () => { /*...*/ });
  });

  describe('Audit Logging', () => {
    it('should log audit event on success', async () => { /*...*/ });
    it('should log audit event on failure', async () => { /*...*/ });
    it('should include user context in audit event', async () => { /*...*/ });
  });
});
```

**Test Coverage**:
- ✅ Valid request returns 200/201
- ✅ Invalid input returns 400
- ✅ Missing auth returns 401
- ✅ Insufficient permissions returns 403
- ✅ Not found returns 404
- ✅ Conflict returns 409
- ✅ Business rule violation returns 422
- ✅ Rate limit returns 429
- ✅ System error returns 500
- ✅ External service down returns 503
- ✅ Audit events logged correctly

Please generate comprehensive handler tests.
```

### Expected Output
- Test file for each handler
- All HTTP status codes tested
- Authorization scenarios covered
- Proper mocking of dependencies
- Audit event verification

---

## Prompt #3: Generate Integration Tests

### Purpose
Creates integration tests that run against local DynamoDB to verify actual data operations and access patterns.

### When to Use
- Verifying ElectroDB schemas
- Testing DynamoDB indexes
- Validating access patterns
- Testing transactions
- Pre-deployment validation

### Prompt

```
I need you to generate integration tests that test repositories against a real local DynamoDB instance.

Requirements:
- Use DynamoDB Local or Docker
- Test actual ElectroDB queries
- Verify all indexes work correctly
- Test access patterns end-to-end
- Test TTL behavior
- Test transactions
- Clean up after each test

Please create:

1. **Setup Script** (test/integration/setup.ts):
```typescript
import { DynamoDBClient } from '@aws-sdk/client-dynamodb';
import { CreateTableCommand, DeleteTableCommand } from '@aws-sdk/client-dynamodb';

export async function setupTestTable() {
  const client = new DynamoDBClient({
    endpoint: 'http://localhost:8000',
    region: 'local',
    credentials: { accessKeyId: 'local', secretAccessKey: 'local' }
  });

  // Create table with all indexes
  await client.send(new CreateTableCommand({
    TableName: 'test-table',
    KeySchema: [
      { AttributeName: 'PK', KeyType: 'HASH' },
      { AttributeName: 'SK', KeyType: 'RANGE' }
    ],
    AttributeDefinitions: [
      { AttributeName: 'PK', AttributeType: 'S' },
      { AttributeName: 'SK', AttributeType: 'S' },
      { AttributeName: 'GSI1PK', AttributeType: 'S' },
      { AttributeName: 'GSI1SK', AttributeType: 'S' }
    ],
    GlobalSecondaryIndexes: [
      {
        IndexName: 'gsi1',
        KeySchema: [
          { AttributeName: 'GSI1PK', KeyType: 'HASH' },
          { AttributeName: 'GSI1SK', KeyType: 'RANGE' }
        ],
        Projection: { ProjectionType: 'ALL' }
      }
    ],
    BillingMode: 'PAY_PER_REQUEST'
  }));
}

export async function teardownTestTable() {
  const client = new DynamoDBClient({...});
  await client.send(new DeleteTableCommand({ TableName: 'test-table' }));
}
```

2. **Integration Tests** for each repository:
```typescript
import { expect } from 'chai';
import { setupTestTable, teardownTestTable } from '../setup';
import { [Entity]Repository } from '../../../src/adapters/secondary/dynamoDb/repositories/[entity].repository';
import { DynamoService } from '../../../src/adapters/secondary/dynamoDb';

describe('[Entity]Repository Integration Tests', () => {
  let repository: [Entity]Repository;

  before(async () => {
    await setupTestTable();
    // Initialize real DynamoDB service pointing to local
    repository = new [Entity]Repository(DynamoService, 'test-service');
  });

  after(async () => {
    await teardownTestTable();
  });

  afterEach(async () => {
    // Clean up test data after each test
    // Scan and delete all items
  });

  describe('Create and Read Operations', () => {
    it('should create entity and retrieve by ID', async () => {
      const entity = await repository.create({
        tenantId: 'AU',
        field1: 'test',
        field2: 42
      });

      const retrieved = await repository.findById(entity.id);
      expect(retrieved).to.deep.equal(entity);
    });
  });

  describe('Query Operations', () => {
    it('should query entities by tenant using GSI1', async () => {
      // Create multiple entities
      await repository.create({ tenantId: 'AU', field1: 'test1', field2: 1 });
      await repository.create({ tenantId: 'AU', field1: 'test2', field2: 2 });
      await repository.create({ tenantId: 'EU', field1: 'test3', field2: 3 });

      // Query by tenant
      const results = await repository.queryByTenant('AU');

      expect(results).to.have.length(2);
      expect(results.every(r => r.tenantId === 'AU')).to.be.true;
    });

    it('should paginate query results', async () => {
      // Create 25 entities
      for (let i = 0; i < 25; i++) {
        await repository.create({ tenantId: 'AU', field1: `test${i}`, field2: i });
      }

      // Query with limit
      const page1 = await repository.queryByTenant('AU', { limit: 10 });
      expect(page1.items).to.have.length(10);
      expect(page1.cursor).to.exist;

      // Get next page
      const page2 = await repository.queryByTenant('AU', {
        limit: 10,
        cursor: page1.cursor
      });
      expect(page2.items).to.have.length(10);
    });
  });

  describe('Update Operations', () => {
    it('should update entity and modify updatedAt', async () => {
      const entity = await repository.create({ tenantId: 'AU', field1: 'original', field2: 1 });
      const originalUpdatedAt = entity.updatedAt;

      // Wait a moment to ensure timestamp changes
      await new Promise(resolve => setTimeout(resolve, 10));

      const updated = await repository.update(entity.id, { field1: 'updated' });

      expect(updated.field1).to.equal('updated');
      expect(updated.field2).to.equal(1); // Unchanged
      expect(updated.updatedAt).to.not.equal(originalUpdatedAt);
    });

    it('should support conditional updates', async () => {
      const entity = await repository.create({ tenantId: 'AU', field1: 'test', field2: 1 });

      // Update with condition
      await repository.updateConditional(entity.id,
        { field2: 2 },
        { field2: 1 } // Only update if field2 is 1
      );

      const updated = await repository.findById(entity.id);
      expect(updated.field2).to.equal(2);

      // Try to update again with wrong condition
      try {
        await repository.updateConditional(entity.id,
          { field2: 3 },
          { field2: 1 } // Will fail, field2 is now 2
        );
        expect.fail('Should have thrown error');
      } catch (error) {
        expect(error.message).to.include('ConditionalCheckFailed');
      }
    });
  });

  describe('Delete Operations', () => {
    it('should delete entity', async () => {
      const entity = await repository.create({ tenantId: 'AU', field1: 'test', field2: 1 });

      await repository.delete(entity.id);

      const retrieved = await repository.findById(entity.id);
      expect(retrieved).to.be.null;
    });
  });

  describe('Batch Operations', () => {
    it('should batch create multiple entities', async () => {
      const entities = [
        { tenantId: 'AU', field1: 'test1', field2: 1 },
        { tenantId: 'AU', field1: 'test2', field2: 2 },
        { tenantId: 'AU', field1: 'test3', field2: 3 }
      ];

      const created = await repository.batchCreate(entities);

      expect(created).to.have.length(3);
      expect(created.every(e => e.id)).to.be.true;
    });
  });

  describe('Transaction Operations', () => {
    it('should execute transaction atomically', async () => {
      const entity1 = await repository.create({ tenantId: 'AU', field1: 'test1', field2: 1 });

      // Transaction: update entity1 and create entity2
      await repository.transaction([
        { type: 'update', id: entity1.id, data: { field2: 10 } },
        { type: 'create', data: { tenantId: 'AU', field1: 'test2', field2: 2 } }
      ]);

      // Verify both operations succeeded
      const updated = await repository.findById(entity1.id);
      expect(updated.field2).to.equal(10);

      const all = await repository.queryByTenant('AU');
      expect(all).to.have.length(2);
    });

    it('should rollback transaction on error', async () => {
      const entity1 = await repository.create({ tenantId: 'AU', field1: 'test1', field2: 1 });

      try {
        // Transaction with invalid operation
        await repository.transaction([
          { type: 'update', id: entity1.id, data: { field2: 10 } },
          { type: 'create', data: { tenantId: 'INVALID', field1: 'test2', field2: 2 } } // Invalid tenant
        ]);
        expect.fail('Should have thrown error');
      } catch (error) {
        // Transaction should rollback
        const entity = await repository.findById(entity1.id);
        expect(entity.field2).to.equal(1); // Not updated

        const all = await repository.queryByTenant('AU');
        expect(all).to.have.length(1); // Entity2 not created
      }
    });
  });

  describe('TTL Behavior', () => {
    it('should set expiresAt for TTL', async () => {
      const expiresAt = Math.floor(Date.now() / 1000) + 3600; // 1 hour from now

      const entity = await repository.create({
        tenantId: 'AU',
        field1: 'test',
        field2: 1,
        expiresAt
      });

      expect(entity.expiresAt).to.equal(expiresAt);

      // Note: Actual deletion by DynamoDB TTL takes time (up to 48 hours)
      // This test just verifies the attribute is set
    });
  });
});
```

3. **Docker Compose** for local DynamoDB:
```yaml
# test/integration/docker-compose.yml
version: '3.8'
services:
  dynamodb-local:
    image: amazon/dynamodb-local:latest
    container_name: dynamodb-local
    ports:
      - "8000:8000"
    command: "-jar DynamoDBLocal.jar -sharedDb -inMemory"
```

4. **NPM Scripts**:
```json
{
  "scripts": {
    "test:integration": "docker-compose -f test/integration/docker-compose.yml up -d && mocha test/integration/**/*.integration.test.ts && docker-compose -f test/integration/docker-compose.yml down",
    "test:integration:watch": "docker-compose -f test/integration/docker-compose.yml up -d && mocha --watch test/integration/**/*.integration.test.ts"
  }
}
```

Please generate the complete integration test suite.
```

### Expected Output
- Integration test files for all repositories
- Setup/teardown scripts
- Docker Compose configuration
- Tests for all access patterns
- Transaction and batch operation tests
- NPM scripts for running tests

### Running Integration Tests
```bash
# Start DynamoDB Local
docker-compose -f test/integration/docker-compose.yml up -d

# Run integration tests
npm run test:integration

# Stop DynamoDB Local
docker-compose -f test/integration/docker-compose.yml down
```

---

## Prompt #4: Generate Security Tests

### Purpose
Creates tests specifically for security concerns: authentication, authorization, input validation, injection attacks, etc.

### When to Use
- Security review
- Penetration testing prep
- Compliance audit
- After security incidents

### Prompt

```
I need you to generate comprehensive security tests for this microservice.

Please create security test suites covering:

1. **Authentication Tests** (test/security/authentication.test.ts):
   - Valid JWT token succeeds
   - Invalid JWT token fails with 401
   - Expired JWT token fails with 401
   - Missing JWT token fails with 401
   - Tampered JWT signature fails with 401
   - Revoked JWT token fails with 401

2. **Authorization Tests** (test/security/authorization.test.ts):
   - User with correct role succeeds
   - User without required role gets 403
   - User accessing own resources succeeds
   - User accessing other user's resources gets 403
   - Admin can access all resources
   - Feature flag controls access correctly

3. **Input Validation Tests** (test/security/validation.test.ts):
   - SQL injection attempts blocked
   - NoSQL injection attempts blocked
   - XSS payloads sanitized
   - Command injection blocked
   - Path traversal blocked
   - Excessively long inputs rejected
   - Special characters handled correctly
   - Schema validation catches all invalid inputs

4. **Data Protection Tests** (test/security/data-protection.test.ts):
   - PII is never logged in plaintext
   - Sensitive data masked in error messages
   - Database queries use parameterized inputs
   - Encryption at rest configured
   - TLS enforced for external connections

5. **Rate Limiting Tests** (test/security/rate-limiting.test.ts):
   - Rate limit enforced per user
   - Rate limit enforced per IP
   - 429 returned when limit exceeded
   - Retry-After header included

Generate comprehensive security tests using Mocha, Chai, and Sinon.
Include realistic attack vectors and edge cases.
```

### Expected Output
- Security-focused test suites
- Attack vector coverage
- Validation tests
- Authorization tests
- Data protection tests

---

## Prompt #5: Generate Performance Tests

### Purpose
Creates tests to verify performance characteristics and identify bottlenecks.

### When to Use
- Performance regression detection
- Before major releases
- Capacity planning
- Optimization validation

### Prompt

```
I need you to generate performance tests for critical functions in this microservice.

Requirements:
- Test API endpoint response times
- Test database query performance
- Test concurrent request handling
- Test memory usage
- Identify performance regressions

Please create:

1. **API Performance Tests** (test/performance/api.perf.test.ts):
```typescript
import { expect } from 'chai';
import { performance } from 'perf_hooks';

describe('API Performance Tests', () => {
  it('should respond to GET /entities within 500ms (p95)', async () => {
    const times: number[] = [];

    // Run 100 requests
    for (let i = 0; i < 100; i++) {
      const start = performance.now();
      await handler(createGetRequest());
      const end = performance.now();
      times.push(end - start);
    }

    // Calculate p95
    times.sort((a, b) => a - b);
    const p95 = times[Math.floor(times.length * 0.95)];

    expect(p95).to.be.lessThan(500);
  });

  it('should handle 100 concurrent requests', async () => {
    const requests = Array(100).fill(null).map(() =>
      handler(createGetRequest())
    );

    const start = performance.now();
    await Promise.all(requests);
    const end = performance.now();

    const totalTime = end - start;
    console.log(`100 concurrent requests completed in ${totalTime}ms`);

    expect(totalTime).to.be.lessThan(5000); // Should complete within 5 seconds
  });
});

describe('Database Performance Tests', () => {
  it('should query by ID within 100ms', async () => {
    const times: number[] = [];

    for (let i = 0; i < 50; i++) {
      const start = performance.now();
      await repository.findById('test-id');
      const end = performance.now();
      times.push(end - start);
    }

    const avg = times.reduce((a, b) => a + b, 0) / times.length;
    expect(avg).to.be.lessThan(100);
  });

  it('should handle batch operations efficiently', async () => {
    const entities = Array(100).fill(null).map((_, i) => ({
      tenantId: 'AU',
      field1: `test${i}`,
      field2: i
    }));

    const start = performance.now();
    await repository.batchCreate(entities);
    const end = performance.now();

    const totalTime = end - start;
    const perItem = totalTime / 100;

    console.log(`Batch create: ${totalTime}ms total, ${perItem}ms per item`);
    expect(perItem).to.be.lessThan(50); // Should be < 50ms per item
  });
});

describe('Memory Usage Tests', () => {
  it('should not leak memory during repeated operations', () => {
    const memBefore = process.memoryUsage().heapUsed;

    // Perform many operations
    for (let i = 0; i < 1000; i++) {
      const entity = { tenantId: 'AU', field1: `test${i}`, field2: i };
      // Process entity
    }

    global.gc(); // Force garbage collection (run node with --expose-gc)

    const memAfter = process.memoryUsage().heapUsed;
    const memIncrease = memAfter - memBefore;

    console.log(`Memory increase: ${memIncrease / 1024 / 1024}MB`);
    expect(memIncrease).to.be.lessThan(50 * 1024 * 1024); // < 50MB
  });
});
```

2. **Load Test Script** (scripts/load-test.ts):
```typescript
// Artillery.io configuration for load testing
// artillery run load-test.yml
```

Please generate performance tests for critical paths.
```

### Expected Output
- Performance test suite
- Response time tests
- Concurrency tests
- Memory usage tests
- Load test configuration

---

## Prompt #6: Generate Contract Tests

### Purpose
Creates tests that verify API contracts and event schemas remain stable.

### When to Use
- Preventing breaking changes
- Ensuring backward compatibility
- Consumer-driven contract testing
- API versioning

### Prompt

```
I need you to generate contract tests to ensure API and event schemas remain stable.

Please create:

1. **API Contract Tests** (test/contracts/api.contract.test.ts):
   - Response schema matches OpenAPI spec
   - Request validation matches schema
   - Error responses follow standard format
   - No unexpected fields in responses

2. **Event Contract Tests** (test/contracts/events.contract.test.ts):
   - Published events match expected schema
   - Event versioning is correct
   - Required fields always present
   - Consumer contracts honored

3. **Integration Contract Tests**:
   - Calls to other services use correct schema
   - Responses from other services handled correctly

Use JSON Schema validation to verify contracts.

Generate comprehensive contract tests.
```

### Expected Output
- API contract tests
- Event schema tests
- Integration contract tests
- JSON Schema validators

---

# Quality Assurance Prompts

## Prompt #7: Code Coverage Analysis

### Purpose
Analyzes code coverage and identifies gaps.

### Prompt

```
I need you to analyze the code coverage report and identify testing gaps.

Please:

1. Run: npm run coverage
2. Read the coverage report from coverage/lcov-report/index.html
3. Identify files with <80% coverage
4. For each file with low coverage:
   - List uncovered lines
   - Identify untested branches
   - Suggest test cases to increase coverage

5. Prioritize based on:
   - Critical business logic (highest priority)
   - API handlers
   - Repository operations
   - Error handling paths
   - Edge cases

6. Generate missing tests to reach >80% coverage

Provide a coverage improvement plan.
```

### Expected Output
- Coverage gap analysis
- Prioritized list of files needing tests
- Suggested test cases
- Generated tests for critical gaps

---

## Prompt #8: Test Quality Review

### Purpose
Reviews existing tests for quality and suggests improvements.

### Prompt

```
I need you to review the quality of existing tests and suggest improvements.

Please analyze all test files and check for:

1. **Test Structure**:
   - Descriptive test names (it('should...'))
   - Proper setup/teardown (beforeEach/afterEach)
   - Good organization (describe blocks)

2. **Test Coverage**:
   - Happy path tested
   - Error cases tested
   - Edge cases tested
   - Boundary conditions tested

3. **Test Independence**:
   - Tests don't depend on each other
   - Proper cleanup after each test
   - No shared mutable state

4. **Assertion Quality**:
   - Specific assertions (not just "truthy")
   - Meaningful error messages
   - Testing behavior, not implementation

5. **Mock Quality**:
   - Appropriate use of mocks vs stubs
   - Mocks are verified
   - No over-mocking

6. **Test Maintainability**:
   - No code duplication
   - Helper functions for common setup
   - Fixtures for test data

For each issue found, suggest improvements.

Generate a test quality report with recommendations.
```

### Expected Output
- Test quality assessment
- List of issues found
- Recommended improvements
- Refactoring suggestions

---

## Prompt #9: Generate Mutation Tests

### Purpose
Uses mutation testing to verify test effectiveness.

### When to Use
- Verifying test quality
- Finding weak tests
- Ensuring tests actually catch bugs

### Prompt

```
I need you to set up mutation testing for this microservice.

Mutation testing works by:
1. Introducing small changes (mutations) to code
2. Running tests against mutated code
3. If tests still pass, the mutation "survived" (weak tests)
4. If tests fail, the mutation was "killed" (good tests)

Please:

1. Install Stryker mutation testing:
   npm install --save-dev @stryker-mutator/core @stryker-mutator/mocha-runner @stryker-mutator/typescript-checker

2. Create stryker.conf.json:
```json
{
  "mutator": "typescript",
  "packageManager": "npm",
  "testRunner": "mocha",
  "reporters": ["html", "clear-text", "progress"],
  "coverageAnalysis": "perTest",
  "mutate": [
    "src/**/*.ts",
    "!src/**/*.test.ts"
  ],
  "mochaOptions": {
    "spec": ["test/**/*.test.ts"]
  }
}
```

3. Add NPM script:
   "test:mutation": "stryker run"

4. Run mutation tests and analyze results

5. For survived mutations, generate additional tests to kill them

Generate mutation test configuration and improvements.
```

### Expected Output
- Mutation testing setup
- Configuration files
- Analysis of survived mutations
- Additional tests to improve mutation score

---

# Continuous Quality

## Prompt #10: Pre-commit Test Generation

### Purpose
Generates tests for uncommitted code changes.

### Prompt

```
I have uncommitted code changes. Please generate tests for these changes.

Steps:
1. Run: git diff to see changes
2. Identify new or modified functions
3. Generate tests for changed code
4. Ensure new code has >80% coverage before commit

For each changed function, generate:
- Unit tests
- Integration tests (if applicable)
- Update existing tests if behavior changed

Generate tests for uncommitted changes.
```

---

## Prompt #11: CI/CD Test Pipeline Setup

### Purpose
Creates GitLab CI configuration for running tests.

### Prompt

```
I need you to create a comprehensive CI/CD test pipeline for this microservice.

Please create .gitlab-ci.yml with:

1. **Stages**:
   - lint
   - test
   - integration-test
   - security-scan
   - coverage-report

2. **Jobs**:
   - Linting (ESLint)
   - Unit tests (Mocha)
   - Integration tests (with DynamoDB Local)
   - Security scan (GitLab SAST)
   - Coverage reporting (C8)
   - Mutation testing (optional, on merge to main)

3. **Requirements**:
   - Tests must pass to merge
   - Coverage must be >80%
   - No high severity security issues

4. **Artifacts**:
   - Coverage reports
   - Test results

Generate the complete .gitlab-ci.yml for testing.
```

### Expected Output
- Complete GitLab CI configuration
- All test stages configured
- Coverage enforcement
- Security scanning

---

# Summary

Use these prompts to:
1. ✅ Generate comprehensive test suites
2. ✅ Achieve >80% code coverage
3. ✅ Ensure security best practices
4. ✅ Validate performance requirements
5. ✅ Maintain API contracts
6. ✅ Continuously improve test quality
7. ✅ Automate testing in CI/CD

**Test Coverage Goals**:
- Overall: >80%
- Critical paths: >90%
- Repositories: >90%
- Handlers: >85%
- Business logic: >90%

---

**Created**: [Date]

**Maintained By**: Chief Technology Officer

**Questions?**: #engineering Slack channel
