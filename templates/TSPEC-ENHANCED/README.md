# Spacetalk Enhanced TSPEC Templates

Comprehensive technical specification templates and Claude prompts for documenting and testing Spacetalk microservices.

## What's Included

This template package provides everything needed to create world-class technical documentation for Spacetalk microservices:

### 📋 Documentation Templates

1. **[TSPEC-XXX.md](TSPEC-XXX.md)** - Main technical specification
   - Business overview and requirements
   - Technical architecture and design
   - Security and compliance
   - Deployment and configuration
   - Comprehensive and detailed

2. **[TSPEC-XXX-functions.md](TSPEC-XXX-functions.md)** - Function specifications
   - Lambda function documentation
   - API endpoint details
   - Event handlers
   - Scheduled tasks
   - Request/response specifications

3. **[TSPEC-XXX-table-schema.md](TSPEC-XXX-table-schema.md)** - Database schema
   - DynamoDB single table design
   - ElectroDB entity schemas
   - Access patterns
   - Index configuration

4. **[TSPEC-XXX-security.md](TSPEC-XXX-security.md)** - Security documentation
   - STRIDE threat analysis
   - Security controls
   - SOC2 compliance mapping
   - GDPR requirements
   - Incident response

5. **[TSPEC-XXX-appendix.md](TSPEC-XXX-appendix.md)** - Examples and samples
   - API request/response examples
   - Event schemas
   - Audit events
   - Configuration samples
   - Error responses

6. **[TSPEC-XXX-improvements.md](TSPEC-XXX-improvements.md)** - Areas for improvement
   - Technical debt tracking
   - Performance optimizations
   - Security improvements
   - Testing gaps
   - Documentation needs
   - Prioritization framework

### 🤖 Claude Prompts

7. **[claude-prompts.md](claude-prompts.md)** - Documentation generation prompts (v2.0.0)
   - 8 specialized prompts for generating TSPEC content
   - Prompts for updating documentation
   - Prompts for auditing completeness
   - OpenAPI specification generation

8. **[test-automation-prompts.md](test-automation-prompts.md)** - Test generation prompts
   - 11 prompts for generating comprehensive test suites
   - Unit tests, integration tests, security tests
   - Performance testing
   - Test quality analysis

9. **[improvement-identification-prompts.md](improvement-identification-prompts.md)** - Improvement identification
   - 11 prompts for identifying areas for improvement
   - Technical debt, performance, security analysis
   - Test coverage, documentation gaps
   - Cost optimization, observability

### 🚀 Automation Scripts

10. **[generate-tspec.sh](generate-tspec.sh)** - Automated documentation generation
    - Validates project structure
    - Copies all templates with proper naming
    - Optionally runs Claude to auto-generate documentation
    - Complete workflow in 2-3 minutes

11. **[copy-templates.sh](copy-templates.sh)** - Simple template copier
    - Quick template copy without automation
    - Manual control over documentation process

### 📖 Guides

12. **[USAGE.md](USAGE.md)** - Complete usage guide
    - Detailed instructions for all scripts
    - Workflow recommendations
    - Troubleshooting
    - Best practices

13. **[00-template-guide.md](00-template-guide.md)** - Template overview
14. **[README.md](README.md)** - This file

---

## Why Use These Templates?

### Comprehensive Coverage
- Covers all aspects: business, technical, security, compliance
- Aligned with Spacetalk's hexagonal architecture
- Matches your SST/ElectroDB/TypeScript stack
- Includes SOC2, GDPR, IEC 62304 considerations

### AI-Powered Generation
- Claude prompts dramatically reduce documentation time
- Generate 80% of documentation from code analysis
- Consistent structure across all microservices
- Easy to maintain and update

### Quality & Compliance
- SOC2 Type II compliant structure
- GDPR requirements integrated
- IEC 62304 medical device software considerations
- Security-first approach with threat modeling

### Developer Friendly
- Clear, actionable documentation
- Examples and code snippets throughout
- Practical guidance, not just templates
- Integrated with development workflow

### Continuous Improvement
- Systematic identification of technical debt and improvements
- Transparent tracking of areas needing work
- Data-driven prioritization (impact/effort framework)
- 20% time allocation ensures steady progress
- Celebration of completed improvements
- Quarterly trend analysis

---

## Quick Start

**📖 For detailed usage instructions, see [USAGE.md](USAGE.md)**

### Option 1: Automated Generation (Recommended)

Use the automated script to copy templates and generate documentation:

```bash
# Navigate to your microservice
cd /Users/sean/dev/platform-ms/ms-auth

# Run the generation script
/Users/sean/dev/platform-ms/architecture-design/templates/TSPEC-ENHANCED/generate-tspec.sh

# Follow the prompts - it will:
# 1. Validate your project structure
# 2. Copy all templates to docs/
# 3. Optionally run Claude to auto-generate documentation
```

**Time to complete:** 2-3 minutes + review time

**What you get:**
- ✅ All 6 TSPEC files properly named (e.g., TSPEC-auth.md)
- ✅ Prompt reference files in docs/.prompts/
- ✅ 80-90% complete documentation ready for review

### Option 2: Manual Template Copy

If you prefer manual control:

```bash
# Navigate to your microservice
cd /Users/sean/dev/platform-ms/ms-auth

# Copy templates only
/Users/sean/dev/platform-ms/architecture-design/templates/TSPEC-ENHANCED/copy-templates.sh

# Then use Claude prompts manually from docs/.prompts/
```

**Time to complete:** 2-3 hours manual documentation

### Option 3: Set Up Aliases

For easy access from any directory:

```bash
# Add to ~/.zshrc or ~/.bashrc
alias tspec-generate="/Users/sean/dev/platform-ms/architecture-design/templates/TSPEC-ENHANCED/generate-tspec.sh"
alias tspec-copy="/Users/sean/dev/platform-ms/architecture-design/templates/TSPEC-ENHANCED/copy-templates.sh"

# Then use from anywhere
cd /path/to/any/microservice
tspec-generate
```

---

### Using Claude to Generate Documentation

Open Claude Code in your microservice directory and use the prompts from [claude-prompts.md](claude-prompts.md):

**Prompt #1 - Generate Main TSPEC**:
```
I need you to generate a comprehensive technical specification (TSPEC) for this microservice.

Context about this service:
- Service name: ms-[YOUR-SERVICE-NAME]
- TSPEC number: TSPEC-116
- This service is part of the Spacetalk platform

[Follow the full prompt from claude-prompts.md]
```

**Prompt #2 - Document Functions**:
```
I need you to generate comprehensive function documentation for all Lambda functions...
[Follow the full prompt from claude-prompts.md]
```

Continue with prompts #3, #4, and #5 to complete your documentation.

### 3. Generate Test Suites

Use prompts from [test-automation-prompts.md](test-automation-prompts.md):

**Prompt #1 - Repository Tests**:
```
I need you to generate comprehensive unit tests for all repositories...
[Follow the full prompt from test-automation-prompts.md]
```

**Prompt #2 - API Handler Tests**:
```
I need you to generate comprehensive unit tests for API handlers...
[Follow the full prompt from test-automation-prompts.md]
```

### 4. Review and Refine

1. Review generated documentation for accuracy
2. Fill in "TBC" sections with business context
3. Add mission alignment and business requirements
4. Run generated tests: `npm run test`
5. Check coverage: `npm run coverage`
6. Commit to repository

---

## Template Structure

### Main TSPEC (TSPEC-XXX.md)

```
# TSPEC-XXX: Service Name

## Business Overview
- What problem does this solve?
- Mission alignment
- Requirements
- Data managed
- Who interacts with it

## Technical Overview
- Architecture pattern
- Interaction patterns
- Data flow
- Performance targets

## Design & Configuration
- Infrastructure setup
- Multi-region considerations
- Security controls
- Deployment process

## Operational Considerations
- Monitoring & alerting
- Disaster recovery
- Cost optimization
```

### Function Specification (TSPEC-XXX-functions.md)

For each Lambda function:
- Basic information and configuration
- API endpoints (if applicable)
- Request/response specifications
- Authorization requirements
- Processing logic
- Error handling
- Dependencies
- Performance characteristics
- Sequence diagrams

### Table Schema (TSPEC-XXX-table-schema.md)

- DynamoDB configuration
- ElectroDB schema definitions
- Entity models
- Access patterns
- Index design
- Example queries

### Security (TSPEC-XXX-security.md)

- Data classification
- STRIDE threat analysis
- Security controls (auth, encryption, validation)
- Compliance mappings (SOC2, GDPR)
- Incident response
- Security testing

### Appendix (TSPEC-XXX-appendix.md)

- API request/response examples
- Audit event schemas
- Internal event schemas
- Database object examples
- Configuration examples
- Error response examples

---

## Documentation Workflow

### Initial Documentation (New Service)

1. **Setup** (10 minutes)
   - Copy templates to docs/
   - Rename with correct TSPEC number

2. **Generate** (30-60 minutes)
   - Use Claude Prompt #1 for main TSPEC
   - Use Claude Prompt #2 for functions
   - Use Claude Prompt #3 for table schema
   - Use Claude Prompt #4 for security
   - Use Claude Prompt #5 for appendix

3. **Review** (30-45 minutes)
   - Fill in business context
   - Verify technical accuracy
   - Add mission alignment
   - Complete "TBC" sections

4. **Commit** (5 minutes)
   - Commit documentation with code
   - Link TSPEC in README.md

**Total Time**: 2-3 hours (vs 8-16 hours manually)

### Ongoing Maintenance

1. **On Code Changes**:
   - Use Claude Prompt #8 to update documentation
   - Commit docs with code changes

2. **Quarterly Review**:
   - Use Claude Prompt #11 for audit
   - Update metrics with actual data
   - Review security controls

3. **Before Major Releases**:
   - Update version numbers
   - Review limitations
   - Update CHANGELOG

---

## Test Generation Workflow

### Initial Test Suite (New Service)

1. **Repository Tests** (30 minutes)
   - Use Test Automation Prompt #1
   - Review and run tests
   - Aim for >90% coverage

2. **API Handler Tests** (45 minutes)
   - Use Test Automation Prompt #2
   - Cover all endpoints
   - Test auth and validation

3. **Integration Tests** (30 minutes)
   - Use Test Automation Prompt #3
   - Set up local DynamoDB
   - Test access patterns

4. **Security Tests** (20 minutes)
   - Use Test Automation Prompt #4
   - Test auth/authz
   - Test injection attacks

5. **Coverage Analysis** (10 minutes)
   - Use Test Automation Prompt #7
   - Fill coverage gaps
   - Reach >80% overall

**Total Time**: 2-3 hours for comprehensive test suite

### Ongoing Test Maintenance

1. **On New Features**:
   - Use Test Automation Prompt #9 for specific functions
   - Ensure >80% coverage maintained

2. **Test Quality**:
   - Use Test Automation Prompt #8 for quality review
   - Refactor and improve

3. **Performance**:
   - Use Test Automation Prompt #5 before releases
   - Catch regressions early

---

## Improvement Tracking Workflow

### Quarterly Review (4-5 hours)

1. **Comprehensive Analysis** (2 hours)
   - Use Improvement Identification Prompt #1
   - Review all identified improvements
   - Categorize and prioritize

2. **Deep Dives** (2 hours)
   - Security: Use Prompt #4
   - Performance: Use Prompt #3
   - Testing: Use Prompt #5
   - Cost: Use Prompt #9

3. **Planning** (1 hour)
   - Prioritize using impact/effort framework
   - Select items for quarter
   - Create JIRA tickets
   - Allocate 20% of sprint capacity

### Sprint Planning (30 minutes)

1. **Quick Wins**:
   - Use Improvement Identification Prompt #7
   - Select 1-2 quick wins for sprint

2. **Progress Review**:
   - Update TSPEC-XXX-improvements.md
   - Mark completed items
   - Celebrate wins

### Continuous Improvement

- **On Code Review**: Flag new technical debt
- **On Incidents**: Add to improvements doc
- **On Performance Issues**: Use Prompt #3
- **Monthly**: Review dependencies (Prompt #11)

**Time Allocation**: Reserve 20% of sprint capacity for improvements

---

## Compliance Checklist

### SOC2 Type II

- [x] Audit logging documented (TSPEC-XXX-security.md)
- [x] Access controls defined (TSPEC-XXX-security.md)
- [x] Data encryption specified (TSPEC-XXX.md, TSPEC-XXX-security.md)
- [x] Change management process (README.md, .gitlab-ci.yml)
- [x] Incident response procedures (TSPEC-XXX-security.md)
- [x] Data retention policies (TSPEC-XXX.md)

### GDPR

- [x] Data classification (TSPEC-XXX-security.md)
- [x] Right to access endpoint (TSPEC-XXX-functions.md)
- [x] Right to erasure endpoint (TSPEC-XXX-functions.md)
- [x] Data minimization (TSPEC-XXX.md)
- [x] Consent management (TSPEC-XXX.md)
- [x] Regional data controls (TSPEC-XXX.md)

### IEC 62304 (if applicable)

- [x] Safety classification (TSPEC-XXX-security.md)
- [x] SOUP tracking (TSPEC-XXX.md)
- [x] Risk controls (TSPEC-XXX-security.md)
- [x] Change control (Git, GitLab CI)
- [x] Problem resolution (GitLab issues)

**See detailed IEC 62304 mapping below**

---

## IEC 62304 Medical Device Software Compliance

### Overview

IEC 62304 is the international standard for medical device software lifecycle processes. Spacetalk's health AI capabilities (neurological condition detection) are assessed as Class 1 medical devices by the TGA, requiring compliance with IEC 62304 principles.

These TSPEC templates are designed to support IEC 62304 compliance by providing comprehensive documentation throughout the software development lifecycle.

### Applicability

**When to Apply IEC 62304 Documentation**:
- Services that process health/wellness data used for medical decisions
- Services that integrate with health AI (ms-health-ai)
- Services that provide health monitoring or alerts
- Any service in the data pipeline for medical device features

**When NOT Required**:
- Pure infrastructure services (auth, audit)
- Services handling only non-health data
- Internal tooling

### Software Safety Classification

IEC 62304 requires classification of software based on potential harm:

| Class | Risk Level | Spacetalk Example | Documentation Level |
| ----- | ---------- | ----------------- | ------------------- |
| **Class A** | No injury or damage to health | Auth, Audit services | Standard TSPEC |
| **Class B** | Non-serious injury | Wellness tracking, Goal setting | Enhanced TSPEC |
| **Class C** | Death or serious injury | Health AI detection algorithms | Full IEC 62304 |

**Document Classification in**: TSPEC-XXX-security.md → "Service Classification" section

### IEC 62304 Requirements Mapping

#### 5.1 Software Development Planning

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **5.1.1** Software development plan | TSPEC-XXX.md → Deployment section | Software Development Lifecycle reference |
| **5.1.2** Keep plan updated | README.md → Maintenance section | Quarterly review process |
| **5.1.3** Software development standards | TSPEC-XXX.md → Development Guidelines | Coding standards, architecture patterns |
| **5.1.4** Software architecture | TSPEC-XXX.md → Architecture section | Hexagonal architecture, component diagram |
| **5.1.5** Software configuration management | TSPEC-XXX.md → Deployment section | Git, GitLab CI/CD, versioning |
| **5.1.6** Software requirements | TSPEC-XXX.md → Requirements section | Functional and non-functional requirements |
| **5.1.7** Risk management | TSPEC-XXX-security.md → Threat Model | STRIDE analysis, risk controls |
| **5.1.9** Software verification plan | test-automation-prompts.md | Unit, integration, system test strategy |
| **5.1.10** Risk management integration | TSPEC-XXX-security.md | Risks mapped to mitigations |
| **5.1.11** Documentation | All TSPEC files | Comprehensive documentation |
| **5.1.12** Software configuration items | TSPEC-XXX.md → Design section | Lambda functions, tables, infrastructure |

#### 5.2 Software Requirements Analysis

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **5.2.1** Define requirements | TSPEC-XXX.md → Requirements | Business and technical requirements |
| **5.2.2** Content of requirements | TSPEC-XXX.md → Business Overview | Functional, performance, safety, security |
| **5.2.3** Include risk control | TSPEC-XXX-security.md | Security controls, mitigations |
| **5.2.4** Re-evaluate medical device risk | TSPEC-XXX-improvements.md | Quarterly review includes risk re-assessment |
| **5.2.5** Update requirements | improvement-identification-prompts.md | Systematic requirement review |
| **5.2.6** Verify requirements | TSPEC-XXX-functions.md | Requirement traceability to functions |

#### 5.3 Software Architectural Design

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **5.3.1** Transform requirements into architecture | TSPEC-XXX.md → Technical Overview | Hexagonal architecture pattern |
| **5.3.2** Develop architecture | TSPEC-XXX.md → Architecture | Component diagrams, data flow |
| **5.3.3** Support SOUP items | TSPEC-XXX.md → SOUP section | Complete dependency tracking |
| **5.3.4** Specify functional/performance requirements | TSPEC-XXX.md → Performance Targets | Latency, throughput, availability targets |
| **5.3.5** Specify interfaces | TSPEC-XXX-functions.md | API specifications, event schemas |
| **5.3.6** Segregate SOUP | TSPEC-XXX-table-schema.md | Clear boundaries via hexagonal architecture |

#### 5.4 Software Detailed Design

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **5.4.1** Refine architecture | TSPEC-XXX-functions.md | Detailed function specifications |
| **5.4.2** Develop detailed design | TSPEC-XXX-functions.md | Step-by-step logic documentation |
| **5.4.3** Develop detailed design for interfaces | TSPEC-XXX-appendix.md | Request/response examples |
| **5.4.4** Verify detailed design | Code review process | GitLab merge request reviews |

#### 5.5 Software Unit Implementation and Verification

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **5.5.1** Implement each unit | Source code in src/ | TypeScript implementation |
| **5.5.2** Verify unit implementation | test-automation-prompts.md → Prompt #1 | Unit test generation |
| **5.5.3** Unit verification strategy | TSPEC-XXX.md → Testing Strategy | >80% coverage, Mocha/Chai/Sinon |
| **5.5.4** Document SOUP anomalies | TSPEC-XXX-improvements.md | Dependency issues tracked |
| **5.5.5** Risk control verification | test-automation-prompts.md → Prompt #4 | Security test generation |

#### 5.6 Software Integration and Integration Testing

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **5.6.1** Integrate units | TSPEC-XXX.md → Architecture | Integration points documented |
| **5.6.2** Verify integration | test-automation-prompts.md → Prompt #3 | Integration test generation |
| **5.6.3** Integration test strategy | TSPEC-XXX.md → Testing Strategy | Repository + API integration tests |
| **5.6.4** Document SOUP anomalies | TSPEC-XXX-improvements.md | Integration issues tracked |
| **5.6.5** Integration test procedures | test/ directory | Automated test suites |
| **5.6.6** Integration test records | GitLab CI/CD | Test results in pipeline |
| **5.6.7** Verify risk controls | test-automation-prompts.md → Prompt #4 | Security integration tests |

#### 5.7 Software System Testing

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **5.7.1** Software system testing | TSPEC-XXX.md → Testing Strategy | End-to-end testing approach |
| **5.7.2** Risk control verification | TSPEC-XXX-security.md | Security testing checklist |
| **5.7.3** Regression testing | GitLab CI/CD | Automated regression tests |
| **5.7.4** Test procedures | test-automation-prompts.md | Comprehensive test generation |
| **5.7.5** Test records | Coverage reports | C8 coverage reports |

#### 5.8 Software Release

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **5.8.1** Ensure complete integration | TSPEC-XXX.md → Deployment | SST deployment process |
| **5.8.2** Document known anomalies | TSPEC-XXX-improvements.md | Known limitations section |
| **5.8.3** Evaluate anomalies | improvement-identification-prompts.md | Quarterly review process |
| **5.8.4** Document released versions | CHANGELOG.md | Semantic versioning |
| **5.8.5** Document operating environment | TSPEC-XXX.md → Configuration | AWS environment, dependencies |
| **5.8.6** Record released software | Git tags | Tagged releases in GitLab |
| **5.8.7** Document how to create release | TSPEC-XXX.md → Deployment | Deployment procedures |
| **5.8.8** Archive released software | Git repository | Source code versioning |

#### 6.1 Software Maintenance Plan

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **6.1.1** Maintenance plan | README.md → Maintenance section | Quarterly reviews, update process |
| **6.1.2** Impact analysis procedures | improvement-identification-prompts.md | Comprehensive analysis prompts |
| **6.1.3** Modification approval | GitLab merge requests | Required approvals for main branch |

#### 6.2 Problem Analysis

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **6.2.1** Document problem | GitLab issues | Issue tracking system |
| **6.2.2** Investigate problem | TSPEC-XXX-improvements.md | Problem investigation framework |
| **6.2.3** Advise users of workaround | TSPEC-XXX-appendix.md | Known issues and workarounds |
| **6.2.4** Maintain problem records | GitLab issues | Persistent issue history |
| **6.2.5** Analyze safety impact | TSPEC-XXX-security.md | Risk assessment process |

#### 6.3 Modification Implementation

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **6.3.1** Use development process | TSPEC-XXX.md → Deployment | Follow SDLC for all changes |
| **6.3.2** Re-verify software | GitLab CI/CD | Automated testing on every change |

#### 7.1 Risk Management

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **7.1.1** Document risk management | TSPEC-XXX-security.md → Threat Model | STRIDE analysis |
| **7.1.2** Identify risks | improvement-identification-prompts.md → Prompt #4 | Security gap analysis |
| **7.1.3** Analyze risks | TSPEC-XXX-security.md | Likelihood and impact assessment |
| **7.1.4** Risk control measures | TSPEC-XXX-security.md → Controls | Authentication, encryption, validation |
| **7.1.5** Verify risk controls | test-automation-prompts.md → Prompt #4 | Security testing |
| **7.1.6** Document residual risk | TSPEC-XXX-security.md | Accepted risks section |

#### 8.1 Configuration Management

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **8.1.1** Configuration identification | Git repository | All code versioned |
| **8.1.2** Change control | GitLab merge requests | Review and approval process |
| **8.1.3** Configuration status | Git history | Complete audit trail |

#### 9.1 Software of Unknown Provenance (SOUP)

| IEC 62304 Requirement | TSPEC Template Section | How It's Addressed |
| --------------------- | ---------------------- | ------------------ |
| **9.1.1** Identify SOUP | TSPEC-XXX.md → SOUP section | Complete dependency list |
| **9.1.2** Document SOUP title/manufacturer | package.json | NPM package metadata |
| **9.1.3** Document SOUP version | package.json | Exact versions locked |
| **9.1.4** Document SOUP anomalies | TSPEC-XXX-improvements.md | Known dependency issues |

### SOUP Management Process

#### Identifying SOUP

All third-party dependencies are SOUP under IEC 62304:

```json
// From package.json
{
  "dependencies": {
    "electrodb": "^3.4.3",           // SOUP
    "@aws-sdk/client-dynamodb": "...", // SOUP
    "zod": "^3.22.4"                 // SOUP
  }
}
```

#### SOUP Documentation Template

For each SOUP item, document in TSPEC-XXX.md:

| Field | Description | Example |
| ----- | ----------- | ------- |
| Package | NPM package name | electrodb |
| Version | Exact version used | 3.4.3 |
| Production Use | Used in production? | Yes |
| Purpose | What it's used for | DynamoDB ORM |
| License | Software license | MIT |
| Manufacturer | Package maintainer | tywalch |
| Known Anomalies | Known issues | None affecting our use |
| Security Scan | Last scan date | 2025-10-26 (npm audit clean) |
| Functional Requirements | What we require from it | Type-safe DynamoDB queries |
| Hardware/Software Required | Runtime dependencies | Node.js 22.x |

#### SOUP Assessment Criteria

For medical device software (Class B/C), assess each SOUP:

1. **Maturity**: Is it widely used and maintained?
2. **Security**: Any known vulnerabilities?
3. **Reliability**: History of serious bugs?
4. **Support**: Active maintenance?
5. **Alternatives**: Are there safer alternatives?

**Document in**: TSPEC-XXX.md → SOUP section

#### SOUP Monitoring

**Monthly Process** (use improvement-identification-prompts.md → Prompt #11):
1. Check for updates: `npm outdated`
2. Check for vulnerabilities: `npm audit`
3. Review security advisories
4. Document findings in TSPEC-XXX-improvements.md
5. Plan updates based on risk

### Traceability Matrix

IEC 62304 requires traceability from requirements → design → implementation → tests.

#### Requirements → Functions Traceability

**In TSPEC-XXX-functions.md**, each function should reference requirements:

```markdown
## CreateHealthAlert Function

**Requirements Addressed**: REQ-HEALTH-001, REQ-HEALTH-005

[Function documentation...]
```

#### Functions → Tests Traceability

**In test files**, reference functions being tested:

```typescript
// test/adapters/primary/api/health/createAlert.test.ts
describe('CreateHealthAlert Function (TSPEC-113-functions.md)', () => {
  // Tests for REQ-HEALTH-001
  it('should create alert when threshold exceeded', async () => {
    // Test implementation
  });
});
```

#### Risks → Controls → Tests Traceability

**In TSPEC-XXX-security.md**:

```markdown
### SEC-HEALTH-001: Unauthorized Access to Health Data

**Risk**: Attacker could access patient health data

**Control**: Role-based access control (RBAC)
  - Implementation: src/adapters/primary/api/health/middleware/auth.ts
  - Tests: test/security/authorization.test.ts
  - Verification: SEC-TEST-001

**Residual Risk**: Low (after control)
```

### Change Control for Medical Device Software

For software changes affecting medical device functionality:

#### Change Classification

| Change Type | Examples | Review Required |
| ----------- | -------- | --------------- |
| **Critical** | Algorithm changes, safety controls | Full review, risk analysis |
| **Major** | New features, architectural changes | Technical review, regression testing |
| **Minor** | Bug fixes, performance improvements | Code review, automated tests |
| **Trivial** | Documentation, comments | Code review only |

#### Change Process

1. **Document Change**:
   - Create GitLab issue
   - Describe change and rationale
   - Classify change type

2. **Risk Analysis**:
   - Update TSPEC-XXX-security.md if risks change
   - Document in GitLab issue

3. **Implementation**:
   - Follow development process
   - Update TSPEC documentation
   - Add/update tests

4. **Review**:
   - Code review (always)
   - Technical review (major/critical)
   - Safety review (critical changes)

5. **Verification**:
   - All tests pass
   - Security tests pass
   - Integration tests pass

6. **Documentation**:
   - Update TSPEC files
   - Update CHANGELOG.md
   - Document known anomalies

7. **Release**:
   - Tag release in Git
   - Deploy using documented process
   - Monitor for issues

### Documentation Maintenance Schedule

| Activity | Frequency | Responsible | IEC 62304 Ref |
| -------- | --------- | ----------- | ------------- |
| Update TSPEC for code changes | Per change | Developer | 5.1.2 |
| Review SOUP dependencies | Monthly | Tech Lead | 9.1 |
| Comprehensive improvement analysis | Quarterly | Team | 6.2.2 |
| Risk re-assessment | Quarterly | Tech Lead + Security | 7.1.3 |
| SOUP anomaly review | Quarterly | Tech Lead | 9.1.4 |
| Documentation audit | Quarterly | QA | 5.1.11 |
| Problem record review | Quarterly | Tech Lead | 6.2.4 |

### IEC 62304 Audit Checklist

Use this checklist when preparing for IEC 62304 audits:

#### Documentation Completeness

- [ ] TSPEC-XXX.md complete and current
- [ ] All sections filled (no "TBC" markers)
- [ ] Safety classification documented
- [ ] Requirements documented with IDs
- [ ] Architecture diagrams current
- [ ] All functions documented in TSPEC-XXX-functions.md
- [ ] All SOUP items documented with versions
- [ ] Risk analysis in TSPEC-XXX-security.md complete
- [ ] Known anomalies documented in TSPEC-XXX-improvements.md
- [ ] Test strategy documented

#### Software Development Lifecycle

- [ ] Development process documented and followed
- [ ] Code review records in GitLab merge requests
- [ ] All changes approved before merge
- [ ] Git commit messages reference issues
- [ ] Releases tagged in Git
- [ ] CHANGELOG.md maintained

#### Testing & Verification

- [ ] Test strategy documented
- [ ] Unit tests exist with >80% coverage
- [ ] Integration tests exist
- [ ] Security tests exist for risk controls
- [ ] Test results recorded in CI/CD
- [ ] Regression tests automated
- [ ] Test coverage reports available

#### Risk Management

- [ ] STRIDE threat analysis complete
- [ ] All identified risks have controls
- [ ] Controls are implemented
- [ ] Controls are tested
- [ ] Residual risks documented
- [ ] Risk re-assessment quarterly

#### Problem Resolution

- [ ] Problem tracking system (GitLab issues)
- [ ] Problems documented with details
- [ ] Safety impact assessed
- [ ] Problems linked to fixes
- [ ] Problem resolution documented

#### Configuration Management

- [ ] All code in version control (Git)
- [ ] Change control process followed
- [ ] Configuration status available (Git)
- [ ] Released versions documented
- [ ] Deployment process documented

#### SOUP Management

- [ ] All SOUP items identified
- [ ] SOUP documentation complete
- [ ] SOUP versions locked (package.json)
- [ ] SOUP anomalies documented
- [ ] SOUP security scanning performed
- [ ] SOUP update process defined

### Class-Specific Requirements

#### Class A (No Injury Risk)

**Minimum Documentation** (use standard TSPEC templates):
- TSPEC-XXX.md (main specification)
- TSPEC-XXX-functions.md (function specs)
- Basic SOUP documentation
- Standard testing

**Example Services**: ms-auth, ms-audit

#### Class B (Non-Serious Injury)

**Enhanced Documentation** (use all TSPEC templates):
- All Class A documentation
- TSPEC-XXX-security.md (full threat analysis)
- TSPEC-XXX-improvements.md (problem tracking)
- Enhanced testing (security, integration)
- Quarterly risk review

**Example Services**: ms-wellness, ms-goals

#### Class C (Death or Serious Injury)

**Full IEC 62304 Documentation** (use all templates + additional):
- All Class B documentation
- Detailed risk analysis with FMEA
- Full traceability matrix
- Formal verification procedures
- Independent safety review
- Comprehensive test records
- Change impact analysis for all changes

**Example Services**: ms-health-ai (if algorithms directly impact medical decisions)

### Benefits of This Approach

#### For Development Teams

✅ **Clear Guidance**: Templates provide structure for IEC 62304 compliance
✅ **Efficiency**: Claude prompts automate documentation generation
✅ **Consistency**: Same structure across all medical device software
✅ **Traceability**: Built-in requirement → design → test traceability

#### For Quality Assurance

✅ **Audit Readiness**: Complete documentation always available
✅ **Verification**: Testing strategy and results documented
✅ **Problem Tracking**: Systematic issue identification and resolution
✅ **Risk Management**: STRIDE analysis provides thorough risk assessment

#### For Regulatory Affairs

✅ **Standards Compliance**: Comprehensive mapping to IEC 62304
✅ **Traceability**: Requirements linked to implementation and tests
✅ **Evidence**: Documentation demonstrates compliance
✅ **Change Control**: Git provides complete audit trail

#### For Management

✅ **Visibility**: Transparent technical health and risk status
✅ **Resource Planning**: Clear improvement roadmap
✅ **Risk Oversight**: Quarterly risk reviews
✅ **Audit Preparation**: Always audit-ready

### Getting Started with IEC 62304 Compliance

#### Step 1: Classify Your Software

Determine if your service is part of medical device software:
- Does it process health/wellness data used for medical decisions?
- Does it contribute to health AI outputs?
- Does it provide health monitoring or alerts?

If yes, classify safety risk level (A/B/C).

#### Step 2: Use Appropriate Templates

- **Class A**: Standard TSPEC templates
- **Class B/C**: All TSPEC templates + enhanced sections

#### Step 3: Generate Documentation

Use Claude prompts to generate comprehensive documentation:
1. Main TSPEC (Prompt #1)
2. Function specs (Prompt #2)
3. Security documentation (Prompt #4)
4. Test documentation (Test Prompts #1-4)

#### Step 4: Establish Maintenance Process

- Quarterly reviews (improvement-identification-prompts.md)
- Monthly SOUP monitoring (Prompt #11)
- Document all changes
- Maintain traceability

#### Step 5: Prepare for Audits

Use the IEC 62304 Audit Checklist above to ensure readiness.

---

## Best Practices

### Documentation

1. **Keep it Updated**
   - Update docs with code changes
   - Commit docs and code together
   - Review quarterly

2. **Be Accurate**
   - Documentation should match code
   - Use Claude to regenerate from code
   - Verify technical details

3. **Be Comprehensive**
   - Fill all sections (no "TBC" in main branch)
   - Include examples
   - Add diagrams

4. **Be Practical**
   - Focus on useful information
   - Write for new team members
   - Include troubleshooting

### Testing

1. **Coverage Goals**
   - Overall: >80%
   - Critical paths: >90%
   - Repositories: >90%
   - Handlers: >85%

2. **Test Quality**
   - Test behavior, not implementation
   - Independent tests
   - Clear assertions
   - Good error messages

3. **Test Maintenance**
   - Update tests with code changes
   - Refactor when needed
   - Remove obsolete tests
   - Keep test code clean

---

## Example: Documenting a New Microservice

Let's say you're creating `ms-wellness-goals` (TSPEC-117).

### Step 1: Initial Setup

```bash
cd /Users/sean/dev/platform-ms/ms-wellness-goals
mkdir docs

# Copy templates
cp ../architecture-design/templates/TSPEC-ENHANCED/TSPEC-XXX.md \
   docs/TSPEC-117.md

# ... copy other templates
```

### Step 2: Generate Main TSPEC

Open Claude Code and run:

```
I need you to generate a comprehensive technical specification (TSPEC) for this microservice.

Context about this service:
- Service name: ms-wellness-goals
- TSPEC number: TSPEC-117
- This service manages wellness goals for users, allowing them to set step targets,
  activity goals, and track progress over time
- This service is part of the Spacetalk platform

Please analyze the following to generate the TSPEC:
1. Read sst.config.ts
2. Read package.json
3. Analyze src/ directory structure
4. Check README.md

Using this analysis, populate docs/TSPEC-117.md with accurate information.
```

Claude generates 80% of the main TSPEC in 2-3 minutes.

### Step 3: Fill Business Context

Review the generated TSPEC and add:
- Mission alignment: "Helps users maintain independence through health goals"
- Business requirements from product team
- Specific use cases

### Step 4: Generate Tests

```
I need you to generate comprehensive unit tests for all repositories in ms-wellness-goals.

[Follow Test Automation Prompt #1]
```

### Step 5: Review and Commit

```bash
npm run test
npm run coverage

# Verify >80% coverage
git add docs/ test/
git commit -m "docs: add TSPEC-117 and comprehensive test suite"
```

**Total Time**: ~3 hours for complete documentation and tests

---

## Integration with Development Workflow

### Git Pre-commit Hook

```bash
#!/bin/bash
# .git/hooks/pre-commit

# Check if tests pass
npm run test || exit 1

# Check coverage
npm run coverage

# Extract coverage percentage
COVERAGE=$(cat coverage/coverage-summary.json | jq '.total.lines.pct')

# Fail if coverage < 80%
if (( $(echo "$COVERAGE < 80" | bc -l) )); then
  echo "Coverage is ${COVERAGE}%, must be >80%"
  exit 1
fi
```

### GitLab Merge Request Template

``markdown
## Description
[Description of changes]

## Checklist
- [ ] Tests added/updated
- [ ] Test coverage >80%
- [ ] TSPEC documentation updated
- [ ] API changes documented in appendix
- [ ] Security considerations reviewed
- [ ] Breaking changes noted

## TSPEC Updates
- [ ] Main TSPEC updated (if architecture changed)
- [ ] Functions documented (if new endpoints)
- [ ] Schema updated (if data model changed)
- [ ] Security reviewed (if auth/authz changed)

## Test Coverage
Current coverage: [X]%
```

---

## Troubleshooting

### "Claude generated incorrect information"

**Solution**:
- Verify sst.config.ts and code match expectations
- Provide more specific context in prompt
- Manually correct and re-run for similar sections

### "Documentation is too verbose"

**Solution**:
- These templates are comprehensive for compliance
- Remove sections not applicable to your service
- Create simplified version for internal use

### "Tests don't pass"

**Solution**:
- Claude generates template tests based on code analysis
- Adjust assertions to match actual behavior
- Ensure mocks are configured correctly
- Check that test setup matches your environment

### "Coverage is low"

**Solution**:
- Use Test Automation Prompt #7 to identify gaps
- Generate additional tests for uncovered lines
- Focus on critical paths first

---

## Support and Feedback

### Questions

- **Technical Questions**: #engineering Slack channel
- **Documentation**: sean.bryceland@spacetalk.co
- **Compliance**: [Head of Security email]

### Improvements

Found ways to improve these templates?

1. Create GitLab issue in architecture-design repo
2. Submit merge request with improvements
3. Share in #engineering

### Template Versions

- **v1.0** - Initial release (October 2025)
- Check [CHANGELOG.md](CHANGELOG.md) for updates

---

## Related Resources

### Internal

- [SAD-01: Spacetalk Platform Architecture](../../SAD-01/00-SAD-01.md)
- [Data Models](../../data-model/)
- [Software Development Lifecycle](https://spacetalkco.sharepoint.com/SitePages/SDLC.aspx)
- [ms-common documentation](https://gitlab.cloud.spacetalk.co/product/platform/microservices/ms-common)

### External

- [AWS Serverless Best Practices](https://aws.amazon.com/serverless/)
- [ElectroDB Documentation](https://electrodb.dev/)
- [SST Documentation](https://sst.dev/)
- [Mocha Documentation](https://mochajs.org/)
- [OpenAPI Specification](https://swagger.io/specification/)

---

## License

Internal use only - Spacetalk Limited

---

**Created**: October 2025

**Maintained By**: Chief Technology Officer

**Version**: 1.0.0

**Last Updated**: 2025-10-26
