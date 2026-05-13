# Claude Prompts for Technical Specification Generation

This document contains specialized prompts for use with Claude Code to generate and maintain technical specifications for Spacetalk microservices.

**Note**: For test generation prompts, see [test-automation-prompts.md](test-automation-prompts.md).

## Contents

[[_TOC_]]

---

# Getting Started

## Prerequisites

Before using these prompts:

1. ✅ Your microservice repository is initialized with code
2. ✅ You have SST configuration (`sst.config.ts`)
3. ✅ You have basic folder structure (src/, test/)
4. ✅ You're in the root directory of your microservice

## Quick Start Workflow

1. Copy TSPEC templates to your `docs/` folder
2. Use **Prompt #1** to generate the main technical specification
3. Use **Prompt #2** to document all functions
4. Use **Prompt #3** to document table schema
5. Use **Prompt #4** to generate security documentation
6. Use **Prompt #5** to create appendix examples
7. Use **Prompt #6** to generate OpenAPI specification
8. Review, refine, and commit

**For Tests**: Use [test-automation-prompts.md](test-automation-prompts.md)

---

# Prompt #1: Generate Main Technical Specification

## Purpose
Creates the main TSPEC document by analyzing your codebase structure, sst.config.ts, package.json, and source code.

## When to Use
- Starting a new TSPEC from scratch
- Major refactor requires documentation update
- New microservice needs initial documentation

## Prompt

```
I need you to generate a comprehensive technical specification (TSPEC) for this microservice.

Context about this service:
- Service name: ms-[SERVICE_NAME]
- TSPEC number: TSPEC-[XXX]
- This service is part of the Spacetalk platform (see ~/.claude/CLAUDE.md for company context)

Please analyze the following to generate the TSPEC:

1. Read sst.config.ts to understand:
   - Lambda functions and their configuration
   - DynamoDB tables
   - API Gateway endpoints
   - SNS/SQS resources
   - Environment variables
   - IAM permissions

2. Read package.json to identify:
   - Service description
   - Dependencies (SOUP)
   - Scripts and deployment commands

3. Analyze the src/ directory structure to understand:
   - Hexagonal architecture layers (core, adapters, infrastructure)
   - Domain entities in src/core/entities/
   - API handlers in src/adapters/primary/
   - Repositories in src/adapters/secondary/
   - Business logic

4. Check for any existing documentation in:
   - README.md
   - docs/ folder
   - Data model in architecture-design repo

Using this analysis, populate the TSPEC-XXX.md template located in docs/TSPEC-XXX.md with:

- Business overview (infer from code purpose)
- What information it manages (from entities)
- Who interacts with it (from API endpoints and internal invocations)
- Technical overview (architecture pattern, interaction patterns)
- Data flow diagrams
- Multi-region considerations
- Complete configuration details
- Dependencies and SOUP list
- All technical information sections

Focus on accuracy based on actual code. Mark sections as "TBC" if information cannot be determined from the codebase.

Please generate the populated TSPEC-XXX.md file.
```

## Expected Output
- Fully populated TSPEC-XXX.md file
- Sections filled based on code analysis
- TBC markers where manual input needed
- Accurate technical details from sst.config.ts

## Follow-up Actions
1. Review generated content for accuracy
2. Fill in any "TBC" sections with business context
3. Add mission alignment and business requirements
4. Update diagrams if needed

---

# Prompt #2: Document All Lambda Functions

## Purpose
Generates comprehensive function documentation by analyzing Lambda handler code, API routes, and event handlers.

## When to Use
- After generating main TSPEC
- New functions added to service
- Function specifications outdated

## Prompt

```
I need you to generate comprehensive function documentation for all Lambda functions in this microservice.

Please analyze:

1. sst.config.ts - Find all Lambda function definitions and their:
   - Routes (API Gateway endpoints)
   - Triggers (SQS, SNS, EventBridge)
   - Memory, timeout, and concurrency configuration
   - Environment variables
   - IAM permissions

2. For each function handler file, analyze:
   - Input validation (Zod schemas)
   - Authorization checks (role requirements)
   - Business logic flow
   - Database operations (ElectroDB queries)
   - External service calls
   - Error handling
   - Response formats

3. Categorize functions by type:
   - API Endpoints (REST)
   - Event Handlers (SQS/SNS consumers)
   - Scheduled Tasks (EventBridge cron)
   - Internal Functions (called by other services)

Using this analysis, populate docs/TSPEC-XXX-functions.md with detailed specifications for each function following the template format.

For each function include:
- Basic information and configuration
- API endpoints (if applicable)
- Request inputs (path, query, body)
- Access restrictions (roles, feature flags)
- Step-by-step processing logic
- Response specifications
- Error handling
- Audit events
- Dependencies
- Performance characteristics
- Sequence diagrams

Please generate the complete functions documentation.
```

## Expected Output
- Complete TSPEC-XXX-functions.md file
- One section per Lambda function
- Detailed specifications based on code
- Sequence diagrams for complex flows

## Follow-up Actions
1. Review function logic descriptions
2. Add business context for processing steps
3. Update expected volumes and SLAs
4. Add integration test examples

---

# Prompt #3: Document DynamoDB Table Schema

## Purpose
Generates detailed ElectroDB schema documentation including entities, indexes, and access patterns.

## When to Use
- After entity schemas are defined
- Table schema changes
- New entities added
- Documentation needs update

## Prompt

```
I need you to generate comprehensive DynamoDB table schema documentation for this microservice.

Please analyze:

1. src/adapters/secondary/dynamoDb/entities/ - For each entity schema:
   - ElectroDB entity definition
   - Attributes and their types
   - Validation rules
   - Indexes (primary, GSI1, GSI2, etc.)
   - Composite key structure

2. src/adapters/secondary/dynamoDb/repositories/ - For each repository:
   - Access patterns (queries)
   - Repository methods (create, update, delete, find)
   - Data transformations

3. src/core/entities/ - Core domain entity interfaces

4. sst.config.ts - DynamoDB table configuration:
   - Table name format
   - Fields and indexes
   - TTL configuration
   - Global table replication

Using this analysis, populate docs/TSPEC-XXX-table-schema.md with:

- Table information and configuration
- ElectroDB service setup
- Detailed schema for each entity:
  - Core domain interface
  - ElectroDB schema with attributes
  - All indexes with composite keys
  - Access pattern documentation
  - Actual PK/SK format examples
  - Repository implementation examples

- Access pattern examples with DynamoDB queries
- TTL configuration
- Global tables setup (if applicable)
- Testing approach

Please generate the complete table schema documentation.
```

## Expected Output
- Complete TSPEC-XXX-table-schema.md file
- Detailed entity schemas
- Access pattern documentation
- Example queries

## Follow-up Actions
1. Verify access patterns match actual usage
2. Add ERD diagram if complex relationships
3. Document data migration strategy
4. Add troubleshooting section

---

# Prompt #4: Generate Security Documentation

## Purpose
Creates comprehensive security documentation including threat model, controls, and compliance mappings.

## When to Use
- Initial TSPEC creation
- Security review required
- Compliance audit preparation
- New security controls added

## Prompt

```
I need you to generate comprehensive security documentation for this microservice.

Please analyze:

1. Authentication & Authorization:
   - How users authenticate (JWT, cookies, bearer tokens)
   - Where authorization checks occur
   - Role requirements in code
   - Feature flag usage

2. Data Protection:
   - What sensitive data is handled (PII, credentials, location)
   - Encryption configuration in sst.config.ts (KMS keys)
   - How PII is masked in logs
   - TTL and data retention

3. Security Controls:
   - Input validation (Zod schemas)
   - Error handling and sanitization
   - Rate limiting implementation
   - Audit logging

4. Dependencies:
   - External service integrations
   - Third-party package usage
   - Inter-service communication patterns

Using this analysis, populate docs/TSPEC-XXX-security.md with:

- Data classification table (what PII/sensitive data exists)
- STRIDE threat analysis with mitigations
- Security controls:
  - Authentication mechanisms
  - Authorization (RBAC, ABAC)
  - Data protection (encryption, masking)
  - Input validation
  - Audit logging
- SOC2 compliance controls
- GDPR requirements (if handling PII)
- IEC 62304 considerations (if medical device software)
- Incident response procedures
- Security testing checklist

For threats, assess likelihood and impact based on:
- API exposure (public vs internal)
- Data sensitivity
- Existing mitigations in code

Please generate the security documentation.
```

## Expected Output
- Complete TSPEC-XXX-security.md file
- STRIDE threat analysis
- Detailed security controls
- Compliance mappings
- Testing checklist

## Follow-up Actions
1. Review threat likelihoods with security team
2. Add any missing security controls
3. Document incident response procedures
4. Schedule security review

---

# Prompt #5: Generate API Examples and Appendix

## Purpose
Creates comprehensive examples of API requests/responses, event schemas, and configuration samples.

## When to Use
- After function documentation complete
- API contracts need documentation
- Integration examples needed

## Prompt

```
I need you to generate comprehensive API examples and appendix documentation for this microservice.

Please analyze:

1. API Handlers - For each endpoint:
   - Request/response types
   - Zod validation schemas
   - Success response formats
   - Error response formats

2. Event Publishers - For events published to SNS:
   - Event schema
   - Event types
   - Metadata included

3. Audit Events - From audit trail calls:
   - Event types
   - Data captured

Using this analysis, populate docs/TSPEC-XXX-appendix.md with:

- API Request/Response Examples:
  - Create, Read, Update, Delete, List operations
  - Full HTTP requests with headers
  - Success responses (200, 201, 204)
  - Error responses (400, 401, 403, 404, 409, 422, 429, 500, 503)
  - Include realistic example data

- Audit Event Schemas:
  - Authentication events
  - Data access events
  - Data modification events
  - Full JSON examples

- Internal Event Schemas:
  - Events published to SNS
  - Event versioning
  - Correlation IDs

- Database Object Examples:
  - DynamoDB items as stored
  - Show actual PK/SK values
  - ElectroDB metadata fields

- Configuration Examples:
  - SST config snippets
  - Environment variable examples

- Sequence Diagrams:
  - Create entity flow
  - Event processing flow
  - Error handling flows

Please generate comprehensive examples with realistic data.
```

## Expected Output
- Complete TSPEC-XXX-appendix.md file
- Full API request/response examples
- Event schema examples
- Configuration samples
- Sequence diagrams

## Follow-up Actions
1. Verify examples match actual API
2. Test examples with real API calls
3. Generate full OpenAPI spec (use Prompt #7)
4. Add to API documentation portal

---

# Prompt #6: Generate OpenAPI Specification

## Purpose
Creates complete OpenAPI 3.0 specification from API handler code.

## When to Use
- API documentation needed
- Client SDK generation
- API portal publishing
- Contract testing

## Prompt

```
I need you to generate a complete OpenAPI 3.0 specification for this microservice's API.

Please analyze:

1. All API handlers defined in sst.config.ts
2. Zod schemas for request/response validation
3. sst.config.ts for route definitions
4. Authentication mechanisms

Generate a complete openapi.json file with:

- API metadata (title, version, description)
- Servers (prod, staging, dev)
- All paths and operations
- Request/response schemas from Zod definitions
- Authentication scheme (cookie or bearer token)
- Error response schemas
- Examples for each endpoint

Use Zod schemas to generate JSON Schema for request/response bodies.

Output location: docs/openapi.json

Please generate the OpenAPI specification.
```

## Expected Output
- Complete openapi.json file
- All endpoints documented
- Schemas from Zod definitions
- Examples included
- Valid OpenAPI 3.0 format

## Follow-up Actions
1. Validate with OpenAPI validator
2. Generate API docs with Swagger UI
3. Publish to API portal
4. Use for client SDK generation

---

# Prompt #7: Update Documentation After Code Changes

## Purpose
Updates existing TSPEC documentation when code changes occur.

## When to Use
- New functions added
- Schema changes
- Configuration updates
- Regular documentation maintenance

## Prompt

```
I need you to update the existing TSPEC documentation to reflect recent code changes.

Changes to analyze:
- Git diff since last documentation update: [provide diff or describe changes]
- New files added
- Modified files
- Deleted files

Please:

1. Read the current TSPEC documentation in docs/

2. Analyze the changes and determine what documentation needs updating:
   - New Lambda functions → Update TSPEC-XXX-functions.md
   - Schema changes → Update TSPEC-XXX-table-schema.md
   - New dependencies → Update TSPEC-XXX.md (SOUP section)
   - Configuration changes → Update TSPEC-XXX.md
   - Security changes → Update TSPEC-XXX-security.md
   - API changes → Update TSPEC-XXX-appendix.md

3. Update only the affected sections, preserving existing content

4. Add a note at the bottom of updated files:
   "Updated: [Date] - [Brief description of changes]"

Please update the documentation to reflect these code changes.
```

## Expected Output
- Updated TSPEC sections
- Preserved existing content
- Change notes added
- Accurate reflection of code

## Follow-up Actions
1. Review changes for accuracy
2. Commit documentation updates with code
3. Update version numbers if needed

---

# Prompt #8: Audit TSPEC for Completeness

## Purpose
Reviews existing TSPEC documentation and identifies gaps or outdated content.

## When to Use
- Quarterly documentation review
- Compliance audit preparation
- Onboarding new team members
- Documentation quality check

## Prompt

```
I need you to audit the existing TSPEC documentation for completeness and accuracy.

Please:

1. Read all TSPEC documents in docs/:
   - TSPEC-XXX.md
   - TSPEC-XXX-functions.md
   - TSPEC-XXX-table-schema.md
   - TSPEC-XXX-security.md
   - TSPEC-XXX-appendix.md
   - TSPEC-XXX-improvements.md (if exists)

2. Analyze the actual codebase:
   - sst.config.ts
   - package.json
   - src/ directory
   - test/ directory

3. Identify gaps:
   - Sections marked "TBC" or "TODO"
   - Functions not documented
   - Schema changes not reflected
   - Outdated configuration
   - Missing security controls
   - Undocumented dependencies

4. Check for accuracy:
   - Function configurations match sst.config.ts
   - Schemas match ElectroDB definitions
   - API examples match actual handlers
   - Dependencies match package.json

Please provide:
1. List of missing sections that need to be filled
2. List of outdated sections that need updates
3. List of undocumented functions, entities, or features
4. Recommendations for improving documentation
5. Compliance checklist status (SOC2, GDPR, IEC 62304 if applicable)

After identifying gaps, offer to fill them in.
```

## Expected Output
- Gap analysis report
- Outdated content list
- Missing documentation list
- Recommendations
- Compliance status

## Follow-up Actions
1. Prioritize documentation gaps
2. Schedule time to fill gaps
3. Assign owners to sections
4. Set documentation review cadence

---

# Maintenance Prompts

## Quarterly Documentation Review

```
It's time for a quarterly TSPEC documentation review. Please:

1. Audit all TSPEC docs for accuracy (use Prompt #8)
2. Update any outdated sections
3. Add any new functions/features since last review
4. Verify security documentation is current
5. Check compliance controls are documented (SOC2, GDPR, IEC 62304)
6. Update dependency list (SOUP)
7. Review and update known limitations section
8. Update performance metrics with actual data from DataDog
9. Update TSPEC-XXX-improvements.md with current improvement status

Provide a summary of changes made and any gaps remaining.
```

## Post-Deployment Documentation Update

```
We just deployed version [X.Y.Z] to production. Please update documentation:

1. Review git log since last deployment
2. Update CHANGELOG.md with changes
3. Update TSPEC with any new functions or changes
4. Update API examples if endpoints changed
5. Add any new environment variables
6. Document any new dependencies
7. Update version numbers in TSPEC documents

Commit documentation updates with message: "docs: update TSPEC for v[X.Y.Z]"
```

## New Team Member Onboarding

```
A new engineer is joining the team. Please generate an onboarding guide using the TSPEC:

1. Create docs/ONBOARDING.md that includes:
   - Service overview from TSPEC
   - Architecture explanation with diagrams
   - Local development setup
   - How to run tests
   - How to deploy to dev
   - Key concepts and entities
   - Common tasks and workflows
   - Links to TSPEC sections

2. Create a "Getting Started" checklist:
   - Environment setup
   - First code change
   - First test
   - First deployment
   - Documentation review

Please generate the onboarding guide.
```

---

# Tips for Using These Prompts

## Best Practices

1. **Always run from repo root**: Ensures Claude can see all files
2. **Provide context**: Reference company context in ~/.claude/CLAUDE.md
3. **Iterate**: Start with main TSPEC, then add details
4. **Review output**: Claude is smart but verify technical accuracy
5. **Commit incrementally**: Don't wait to commit until all docs done
6. **Keep updated**: Update docs with code changes

## Common Issues

### "I don't have enough context"

**Solution**: Provide specific file paths or paste key code snippets

### "This section needs manual input"

**Solution**: Claude will mark sections "TBC" - you fill these based on business knowledge

### "Schema doesn't match code"

**Solution**: Re-run the prompt or manually update; schemas should be source of truth

## Customization

Feel free to modify these prompts for your specific needs:
- Add service-specific context
- Request different output formats
- Focus on specific areas
- Combine multiple prompts

---

# Advanced Workflows

## Prompt Chaining

Chain prompts together for comprehensive documentation:

```bash
# 1. Generate main TSPEC
[Use Prompt #1]

# 2. Generate function docs
[Use Prompt #2]

# 3. Generate schema docs
[Use Prompt #3]

# 4. Generate security docs
[Use Prompt #4]

# 5. Generate appendix
[Use Prompt #5]

# 6. Generate OpenAPI spec
[Use Prompt #7]

# 7. Audit for completeness
[Use Prompt #8]

# 8. Fill identified gaps
[Use specific prompts for gaps]
```

## Continuous Documentation

Integrate into development workflow:

1. **On feature branch creation**: Note what docs will need updating
2. **During development**: Update TSPEC as you go
3. **Before merge request**: Run audit prompt (Prompt #8)
4. **On merge to main**: Auto-generate OpenAPI spec (Prompt #7)
5. **On deployment**: Update CHANGELOG

---

# Next Steps

After generating documentation:

1. ✅ Review all generated content for accuracy
2. ✅ Fill in "TBC" sections with business context
3. ✅ Commit documentation to repo
4. ✅ Share with team for review
5. ✅ Publish API docs to portal (use OpenAPI spec)
6. ✅ Schedule quarterly reviews
7. ✅ Update documentation workflow in CONTRIBUTING.md

**For Tests**: See [test-automation-prompts.md](test-automation-prompts.md) for comprehensive test generation.

**For Improvements**: See [improvement-identification-prompts.md](improvement-identification-prompts.md) for identifying technical debt and areas for improvement.

---

**Created**: October 2025

**Maintained By**: Chief Technology Officer

**Version**: 2.0.0 (Refactored to remove test prompts)

**Questions?**: Reach out in #engineering Slack channel
