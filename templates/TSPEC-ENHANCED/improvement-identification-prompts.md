# Improvement Identification Prompts

Specialized Claude prompts to automatically identify technical debt, performance issues, security gaps, and other areas for improvement in your microservices.

## Contents

[[_TOC_]]

---

# Overview

These prompts help you proactively identify improvements by analyzing your codebase. Use these during:
- Quarterly reviews
- After major releases
- Before planning cycles
- During technical debt sprints
- Onboarding new services

**Philosophy**: Transparency about areas for improvement enables informed prioritization and continuous improvement.

---

# Prompt #1: Comprehensive Improvement Analysis

## Purpose
Performs a complete analysis of the microservice to identify all categories of improvements.

## When to Use
- Quarterly review
- New service assessment
- Before major refactoring
- Technical health check

## Prompt

```
I need you to perform a comprehensive analysis of this microservice to identify areas for improvement.

This analysis should cover:
1. Technical debt
2. Performance optimization opportunities
3. Security improvements
4. Testing gaps
5. Documentation issues
6. Code quality concerns
7. Architecture improvements
8. Infrastructure enhancements
9. Observability gaps

Please analyze:

**Code Analysis**:
1. src/ directory structure and code
   - Look for: Large functions (>200 lines), high complexity, duplication
   - Check: Separation of concerns, hexagonal architecture adherence
   - Identify: Mixed responsibilities, business logic in handlers

2. sst.config.ts
   - Look for: Old runtime versions, missing configurations
   - Check: Lambda memory/timeout settings optimization
   - Identify: Missing monitoring, lack of alarms

3. package.json
   - Look for: Outdated dependencies (major versions behind)
   - Check: Known vulnerabilities (suggest running npm audit)
   - Identify: Unused dependencies

**Test Analysis**:
4. test/ directory
   - Calculate: Current test coverage (unit, integration, e2e)
   - Identify: Untested code paths, missing test types
   - Check: Test quality (assertions, isolation, maintainability)

**Documentation Analysis**:
5. docs/ directory and README.md
   - Identify: Missing or outdated documentation
   - Check: API documentation completeness
   - Look for: Incomplete TSPEC sections

**Performance Analysis**:
6. Scan for performance anti-patterns:
   - DynamoDB scans instead of queries
   - Missing indexes
   - N+1 query patterns
   - Lack of caching
   - Synchronous operations that could be async

**Security Analysis**:
7. Review security concerns:
   - Missing input validation
   - Insufficient error handling
   - PII logging without masking
   - Missing rate limiting
   - Weak authorization checks

**Architecture Analysis**:
8. Review architectural issues:
   - Tight coupling between layers
   - Missing abstractions
   - Shared mutable state
   - Lack of error boundaries

For EACH issue identified, provide:

1. **ID**: [CATEGORY]-[SERVICE]-[NUMBER] (e.g., TD-auth-001)
2. **Title**: Brief description
3. **Category**: Technical Debt / Performance / Security / Testing / Documentation / Code Quality / Architecture / Infrastructure / Observability
4. **Description**: Detailed explanation
5. **Current State**: What exists now
6. **Desired State**: What should exist
7. **Impact Score**: 1-5 (based on severity/business impact)
8. **Effort Score**: 1-5 (based on time to fix)
9. **Priority Score**: Impact / Effort
10. **Recommended Timeline**: Q[X] 202[X]
11. **Risks if Not Addressed**: List of risks

Output the results as a populated TSPEC-XXX-improvements.md file, categorized by type and sorted by priority score within each category.

Also provide:
- Summary statistics (count by category, priority distribution)
- Top 5 highest priority improvements
- Quick wins (high impact, low effort)
- Trend analysis if previous improvement doc exists

Be thorough and honest - this is about transparency and continuous improvement.
```

## Expected Output
- Complete TSPEC-XXX-improvements.md file
- Categorized list of all improvements
- Prioritized by impact/effort
- Statistics and trends
- Actionable recommendations

## Follow-up Actions
1. Review with team in planning meeting
2. Prioritize top items for quarter
3. Create JIRA tickets for planned items
4. Allocate 20% of sprint capacity to improvements

---

# Prompt #2: Technical Debt Identification

## Purpose
Focused analysis of technical debt in code, tests, and documentation.

## When to Use
- Before refactoring sprints
- Code quality reviews
- Onboarding assessment
- Monthly health check

## Prompt

```
I need you to identify all technical debt in this microservice.

Focus on:

**Code Technical Debt**:
1. Large functions (>200 lines) or high cyclomatic complexity (>15)
2. Code duplication (repeated logic across files)
3. Mixed concerns (business logic in HTTP handlers)
4. Poor naming or lack of clarity
5. TODO/FIXME/HACK comments
6. Commented-out code
7. Overly nested conditionals (>3 levels)
8. Long parameter lists (>5 parameters)
9. Missing error handling
10. Magic numbers or strings

**Test Technical Debt**:
1. Low test coverage areas (<80%)
2. Missing test types (unit, integration, e2e)
3. Flaky tests
4. Tests that test implementation, not behavior
5. Lack of test isolation
6. Missing edge case tests

**Documentation Technical Debt**:
1. Missing or outdated README
2. Incomplete TSPEC
3. Undocumented API endpoints
4. Missing code comments for complex logic
5. Out-of-sync documentation

**Dependencies Technical Debt**:
1. Outdated major versions
2. Security vulnerabilities (npm audit)
3. Unused dependencies
4. Dependencies with better alternatives

For each item:
- Provide file path and line numbers
- Explain why it's technical debt
- Suggest how to fix it
- Estimate effort (Small/Medium/Large)
- Assess impact if not fixed

Output a prioritized list of technical debt items for the TSPEC-XXX-improvements.md file.
```

## Expected Output
- List of technical debt items
- Specific file locations
- Fix suggestions
- Priority ranking

---

# Prompt #3: Performance Optimization Analysis

## Purpose
Identifies performance bottlenecks and optimization opportunities.

## When to Use
- Before capacity planning
- User reports slow performance
- Cost optimization initiatives
- Quarterly performance review

## Prompt

```
I need you to identify performance optimization opportunities in this microservice.

Analyze:

**DynamoDB Performance**:
1. Scan operations (should use Query instead)
2. Missing indexes for common access patterns
3. GetItem calls in loops (should batch)
4. Hot partitions (partition key with low cardinality)
5. Over-fetching (retrieving unnecessary attributes)
6. Lack of pagination on large result sets

**Lambda Performance**:
1. Cold start issues:
   - Large deployment packages
   - Too much initialization code
   - Not using provisioned concurrency where needed
2. Memory over/under allocation
3. Synchronous operations that could be async
4. Missing connection pooling for external services
5. Inefficient algorithms (O(n²) where O(n) possible)

**External Service Performance**:
1. Missing timeouts
2. No retry logic or exponential backoff
3. Synchronous calls that could be async
4. Missing circuit breakers
5. No caching of responses

**Code Performance**:
1. Inefficient loops or data structures
2. Unnecessary computations
3. String concatenation in loops
4. Deep object cloning when not needed

**Caching Opportunities**:
1. Repeated database queries
2. Computed values that don't change often
3. External API calls with stable responses
4. User session data

For each optimization opportunity:
- Current performance metrics (if available)
- Expected improvement
- Implementation approach
- Effort estimate
- Priority based on impact

Provide recommendations in order of impact/effort ratio (quick wins first).
```

## Expected Output
- List of performance improvements
- Expected gains
- Implementation approach
- Priority ranking

---

# Prompt #4: Security Gap Analysis

## Purpose
Identifies security vulnerabilities and areas for security improvement.

## When to Use
- Before security audits
- After security incidents
- Quarterly security review
- New service assessment

## Prompt

```
I need you to perform a security gap analysis for this microservice.

Analyze for:

**Authentication & Authorization**:
1. Missing authentication checks
2. Insufficient authorization (role checks)
3. Horizontal privilege escalation risks (accessing others' data)
4. Vertical privilege escalation risks (role escalation)
5. Missing ownership checks
6. Feature flag bypasses

**Input Validation**:
1. Missing input validation (Zod schemas)
2. Insufficient validation (e.g., length limits)
3. SQL injection vectors (if any SQL used)
4. NoSQL injection vectors
5. Command injection vectors
6. Path traversal vulnerabilities
7. XSS vulnerabilities (if rendering user input)

**Data Protection**:
1. PII logged in plaintext
2. Sensitive data in error messages
3. Missing encryption at rest
4. Missing encryption in transit
5. Credentials in code or environment variables
6. Insufficient data masking

**Error Handling**:
1. Verbose error messages exposing internals
2. Stack traces returned to clients
3. Missing error logging
4. Unhandled exceptions

**Rate Limiting & DoS**:
1. Missing rate limiting
2. Missing request size limits
3. No protection against slowloris attacks
4. Unbounded resource consumption

**Dependencies**:
1. Known vulnerabilities (npm audit)
2. Outdated security-critical dependencies
3. Lack of dependency scanning

**Audit & Monitoring**:
1. Missing audit logging for sensitive operations
2. Insufficient audit data
3. Missing security monitoring
4. No alerting on security events

**Configuration**:
1. Default credentials
2. Debug mode in production
3. Overly permissive IAM policies
4. Missing security headers

For each security gap:
- Severity: Critical / High / Medium / Low
- Description and example attack vector
- Impact if exploited
- Mitigation approach
- Effort to fix

Prioritize by severity and exploitability.
```

## Expected Output
- Categorized security gaps
- Severity ratings
- Attack vectors
- Mitigation strategies
- Priority ranking

---

# Prompt #5: Test Coverage Gap Analysis

## Purpose
Identifies gaps in test coverage and suggests missing tests.

## When to Use
- Coverage below targets
- Before major releases
- After finding production bugs
- Quarterly test review

## Prompt

```
I need you to analyze test coverage gaps and suggest missing tests.

Analyze:

**Coverage Analysis**:
1. Read coverage report (if available in coverage/)
2. Identify files with <80% coverage
3. Identify untested code paths
4. Identify untested branches

**Missing Test Types**:
1. Unit tests:
   - Untested repositories
   - Untested handlers
   - Untested business logic
   - Untested utilities

2. Integration tests:
   - Missing repository integration tests
   - Missing end-to-end API flow tests
   - No database integration tests

3. Security tests:
   - Missing authentication tests
   - Missing authorization tests
   - Missing input validation tests

4. Error handling tests:
   - Untested error paths
   - Missing edge case tests
   - No failure scenario tests

**Test Quality Issues**:
1. Tests that don't assert anything meaningful
2. Tests that test implementation, not behavior
3. Lack of test isolation (tests depend on each other)
4. Missing test data setup/teardown
5. Flaky tests

**Missing Test Scenarios**:
1. Happy path not tested
2. Edge cases not covered
3. Boundary conditions not tested
4. Concurrent access not tested
5. Large data volumes not tested

For each gap:
- File/function with insufficient coverage
- Current coverage %
- Missing test scenarios
- Suggested test cases
- Priority (based on criticality of code)

Generate specific test case suggestions that I can implement.
```

## Expected Output
- Coverage gap analysis
- Specific missing test cases
- Test generation suggestions
- Priority ranking

---

# Prompt #6: Documentation Gap Analysis

## Purpose
Identifies missing or outdated documentation.

## When to Use
- Before onboarding new team members
- Quarterly documentation review
- Before major releases
- Compliance audits

## Prompt

```
I need you to identify documentation gaps in this microservice.

Check:

**Technical Specification**:
1. TSPEC-XXX.md completeness:
   - Sections marked "TBC" or "TODO"
   - Outdated configuration details
   - Missing business requirements
   - Outdated dependency list
   - Missing performance metrics

2. TSPEC-XXX-functions.md:
   - Undocumented Lambda functions
   - Missing API endpoint documentation
   - Outdated request/response examples
   - Missing error response documentation

3. TSPEC-XXX-table-schema.md:
   - Schema doesn't match code
   - Missing access patterns
   - Undocumented indexes

4. TSPEC-XXX-security.md:
   - Missing threat analysis
   - Outdated security controls
   - Missing compliance mapping

5. TSPEC-XXX-appendix.md:
   - Missing API examples
   - Outdated event schemas

**API Documentation**:
1. Missing OpenAPI spec
2. Undocumented endpoints
3. Missing request/response examples
4. No error response documentation

**Code Documentation**:
1. Complex functions without comments
2. Unclear variable names
3. Missing JSDoc for exported functions
4. No README in subdirectories

**Operational Documentation**:
1. Missing runbooks
2. No troubleshooting guide
3. Missing deployment instructions
4. No rollback procedures

**Onboarding Documentation**:
1. No getting started guide
2. Missing architecture overview
3. No local development setup
4. Missing testing instructions

For each gap:
- What's missing or outdated
- Where it should be documented
- Priority (Critical / High / Medium / Low)
- Effort to create

Prioritize documentation that unblocks developers or is needed for compliance.
```

## Expected Output
- Comprehensive documentation gap list
- Priority ranking
- Effort estimates
- Recommendations

---

# Prompt #7: Quick Wins Identification

## Purpose
Identifies high-impact, low-effort improvements for immediate action.

## When to Use
- Start of sprint
- Need momentum on improvements
- Limited time available
- Want visible progress

## Prompt

```
I need you to identify "quick win" improvements - high impact with low effort.

Focus on improvements that:
- Take ≤ 2 days to implement
- Have noticeable positive impact
- Low risk to implement
- No major dependencies

Look for:

**Configuration Changes**:
- Update outdated Lambda runtime (nodejs18 → nodejs22)
- Adjust memory allocation for better performance
- Enable Point-in-Time Recovery on DynamoDB
- Add missing CloudWatch alarms

**Simple Code Improvements**:
- Fix obvious bugs or issues
- Add missing validation
- Remove unused code
- Fix TODO comments with simple fixes

**Documentation Quick Wins**:
- Document undocumented API endpoints
- Add examples to existing docs
- Fix broken links
- Update outdated information

**Testing Quick Wins**:
- Add tests for critical uncovered code
- Fix flaky tests
- Add missing assertions

**Security Quick Wins**:
- Mask PII in logs
- Add rate limiting to high-risk endpoints
- Update vulnerable dependencies
- Add missing auth checks

For each quick win:
- Impact: What improves?
- Effort: Hours/days estimate
- Implementation: Step-by-step
- Risk: Very Low / Low
- Priority Score: Impact/Effort (aim for >2.0)

Provide top 10 quick wins sorted by priority score.
```

## Expected Output
- Top 10 quick wins
- Implementation steps
- Effort estimates
- Priority ranking

---

# Prompt #8: Architecture Review

## Purpose
Reviews architectural decisions and identifies improvement opportunities.

## When to Use
- Before major features
- Service is growing complex
- Performance or scaling issues
- Quarterly architecture review

## Prompt

```
I need you to review the architecture of this microservice and identify improvement opportunities.

Analyze:

**Hexagonal Architecture Adherence**:
1. Core domain logic:
   - Is business logic in src/core/?
   - Is it free of infrastructure concerns?
   - Clear domain entities and services?

2. Adapters:
   - Clear separation of primary (incoming) and secondary (outgoing)?
   - HTTP concerns isolated in primary adapters?
   - Database concerns isolated in secondary adapters?

3. Dependencies:
   - Do dependencies point inward (core → adapters)?
   - Any violations (core depending on adapters)?

**Separation of Concerns**:
1. Business logic mixed with HTTP handling?
2. Data access logic in handlers?
3. Cross-cutting concerns (logging, auth) properly abstracted?

**Code Organization**:
1. Clear folder structure?
2. Related code grouped together?
3. Easy to find things?

**Coupling & Cohesion**:
1. Tight coupling between modules?
2. Low cohesion (unrelated things together)?
3. Shared mutable state?

**Abstraction Levels**:
1. Missing abstractions (duplication)?
2. Wrong abstractions (leaky)?
3. Over-abstraction (premature)?

**Error Handling**:
1. Consistent error handling strategy?
2. Error boundaries in place?
3. Proper error propagation?

**Testability**:
1. Easy to test in isolation?
2. Too many dependencies to mock?
3. Side effects making testing hard?

**Scalability**:
1. Stateful components that limit scaling?
2. Single points of contention?
3. Unbounded resource usage?

**Integration Patterns**:
1. Appropriate use of sync vs async?
2. Proper event-driven patterns?
3. Circuit breakers for external services?

For each architectural issue:
- Current pattern
- Why it's problematic
- Recommended pattern
- Migration approach
- Effort estimate

Provide recommendations in order of importance.
```

## Expected Output
- Architectural issues list
- Pattern recommendations
- Migration approaches
- Priority ranking

---

# Prompt #9: Cost Optimization Analysis

## Purpose
Identifies opportunities to reduce AWS costs without sacrificing performance or reliability.

## When to Use
- Monthly cost reviews
- Cost spikes observed
- Budget planning
- Quarterly optimization

## Prompt

```
I need you to identify cost optimization opportunities for this microservice.

Analyze:

**Lambda Costs**:
1. sst.config.ts:
   - Over-provisioned memory (too much memory)
   - Under-provisioned memory (too little, slower, costs more)
   - Long timeouts for fast functions
   - x86 architecture (ARM64 is 20% cheaper)
   - Provisioned concurrency when not needed
   - Not using provisioned concurrency when beneficial

**DynamoDB Costs**:
1. Table configuration:
   - On-demand when provisioned would be cheaper
   - Provisioned when on-demand would be cheaper
   - Over-provisioned capacity
   - Unnecessary Global Secondary Indexes
   - Reading more attributes than needed
   - Scan operations (more expensive than queries)

**Data Transfer Costs**:
1. Cross-region data transfer
2. Unnecessary data fetching
3. Large response payloads

**Storage Costs**:
1. S3 storage without lifecycle policies
2. Old CloudWatch logs not expired
3. Old DynamoDB data not TTL'd

**Compute Optimization**:
1. Cold start optimization (reduce package size)
2. Connection pooling for external services
3. Caching to reduce computation

For each optimization:
- Current cost (estimate if actual not available)
- Expected savings ($ per month)
- Implementation approach
- Risks or tradeoffs
- ROI: Savings / Implementation Effort

Provide recommendations sorted by ROI (best ROI first).
```

## Expected Output
- Cost optimization opportunities
- Expected monthly savings
- ROI calculations
- Implementation approach

---

# Prompt #10: Observability Gap Analysis

## Purpose
Identifies gaps in monitoring, logging, tracing, and alerting.

## When to Use
- After production incidents
- Before major releases
- Quarterly observability review
- Difficult-to-debug issues

## Prompt

```
I need you to identify observability gaps in this microservice.

Analyze:

**Logging**:
1. Adequate logging in all functions?
2. Appropriate log levels (ERROR, WARN, INFO, DEBUG)?
3. Structured logging (JSON)?
4. PII properly masked?
5. Request IDs for correlation?
6. Performance metrics logged?

**Metrics**:
1. CloudWatch metrics:
   - Lambda duration, errors, throttles
   - DynamoDB throttles, latency
   - Custom business metrics?

2. Missing metrics:
   - Business KPIs
   - User actions
   - External service latency
   - Queue depths

**Tracing**:
1. Distributed tracing (X-Ray or APM)?
2. Trace IDs propagated?
3. Service map visibility?

**Alerting**:
1. sst.config.ts or separate alarm config:
   - Error rate alarms?
   - Latency alarms?
   - Throttling alarms?
   - Business metric alarms?

2. Missing alarms:
   - Dead letter queue depth
   - External service failures
   - Data inconsistencies

**Dashboards**:
1. Service health dashboard?
2. Business metrics dashboard?
3. SLA metrics dashboard?

**Runbooks**:
1. Incident response procedures?
2. Troubleshooting guides?
3. Common issues documented?

For each gap:
- What's missing
- Why it's important
- How to implement
- Priority based on incident risk

Prioritize based on past incidents or risk of future incidents.
```

## Expected Output
- Observability gaps
- Implementation recommendations
- Priority ranking
- Risk assessment

---

# Prompt #11: Dependency Update Analysis

## Purpose
Identifies outdated dependencies and suggests update priorities.

## When to Use
- Monthly dependency review
- Security vulnerabilities found
- Before major releases
- Compatibility issues

## Prompt

```
I need you to analyze dependencies and suggest updates.

Analyze:

1. Read package.json dependencies and devDependencies

2. For each dependency:
   - Current version
   - Latest stable version
   - Major versions behind (if any)
   - Known vulnerabilities (suggest running: npm audit)
   - Breaking changes in newer versions

3. Categorize updates:
   - **Critical**: Security vulnerabilities
   - **High**: Major versions behind, blocking other updates
   - **Medium**: Minor versions behind, new features available
   - **Low**: Patch versions behind

4. Check for:
   - Deprecated packages (suggest alternatives)
   - Unused dependencies (suggest removal)
   - Duplicate dependencies (different versions)
   - Missing peer dependencies

For each recommended update:
- Current → Target version
- Breaking changes to handle
- Update effort (Small/Medium/Large)
- Benefits (security, features, performance)
- Risks
- Priority

Also suggest:
- Update strategy (all at once vs. incremental)
- Testing approach
- Rollback plan

Provide updates sorted by priority (critical security first).
```

## Expected Output
- Dependency update list
- Priority ranking
- Breaking changes summary
- Update strategy

---

# Integration with Planning

## Quarterly Planning Workflow

```bash
# 1. Run comprehensive analysis
[Use Prompt #1: Comprehensive Improvement Analysis]

# 2. Review specific areas of concern
[Use Prompts #2-#11 as needed for deeper analysis]

# 3. Prioritize improvements
# - Use prioritization framework from TSPEC-XXX-improvements.md
# - Calculate impact/effort scores
# - Identify quick wins

# 4. Plan quarter
# - Select top priority items
# - Allocate 20% of sprint capacity
# - Create JIRA tickets
# - Assign to sprints

# 5. Track progress
# - Update TSPEC-XXX-improvements.md weekly
# - Review in retrospectives
# - Celebrate completions
```

## Sprint Planning Integration

```bash
# Before sprint planning
[Use Prompt #7: Quick Wins Identification]

# Select 1-2 quick wins for sprint
# Balance with feature work
# Track completion
```

---

# Best Practices

## Running Improvement Analysis

1. **Be Thorough**: Let Claude analyze everything
2. **Be Honest**: Accept findings even if uncomfortable
3. **Be Realistic**: Don't try to fix everything at once
4. **Be Consistent**: Run quarterly, not just when problems arise

## Prioritization

1. **Use Framework**: Impact/Effort scoring
2. **Consider Context**: Business priorities, upcoming features
3. **Balance**: Quick wins + long-term improvements
4. **Communicate**: Share priorities with stakeholders

## Execution

1. **Allocate Time**: 20% of sprint capacity recommended
2. **Track Progress**: Update improvement doc regularly
3. **Celebrate Wins**: Acknowledge completed improvements
4. **Review Trends**: Are we improving or accumulating debt?

## Communication

1. **Transparency**: Share improvement docs with team
2. **Context**: Explain why improvements matter
3. **Progress**: Regularly share completed improvements
4. **Escalation**: Flag high-priority items not being addressed

---

# Example Workflow

## Scenario: Quarterly Review

### Week 1: Analysis

**Monday**:
```bash
# Run comprehensive analysis
[Prompt #1] → TSPEC-XXX-improvements.md

# Read and review results
# Share with team
```

**Tuesday-Wednesday**:
```bash
# Deep dives on key areas
[Prompt #4: Security Gap Analysis]
[Prompt #3: Performance Optimization Analysis]
[Prompt #5: Test Coverage Gap Analysis]

# Update improvement doc with details
```

**Thursday**:
```bash
# Identify quick wins
[Prompt #7: Quick Wins Identification]

# Plan immediate actions
```

**Friday**:
```bash
# Team review meeting
# Prioritize improvements
# Plan quarter allocation
```

### Week 2-13: Execution

- Sprint 1-2: Quick wins + 1 high-priority item
- Sprint 3-4: Medium-priority items
- Sprint 5-6: Long-term improvements

### Week 14: Review

```bash
# Update metrics in improvement doc
# Celebrate completions
# Identify new issues
# Plan next quarter
```

---

# Metrics to Track

## Health Metrics

- **Technical Debt Trend**: Increasing or decreasing?
- **Completion Rate**: % of planned improvements completed
- **Time to Fix**: Average time from identification to completion
- **Impact Delivered**: Sum of impact scores for completed items

## Leading Indicators

- **New Debt Rate**: How fast are we adding technical debt?
- **Fix Rate**: How fast are we addressing improvements?
- **Priority Distribution**: Are we tackling high-priority items?

---

**Created**: 2025-10-26

**Maintained By**: Chief Technology Officer

**Version**: 1.0.0
