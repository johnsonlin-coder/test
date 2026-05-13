# TSPEC-XXX: [Service Name] - Security Considerations

Refer also to the:
- [Technical Specification](TSPEC-XXX.md)
- [Function Specification](TSPEC-XXX-functions.md)
- [Table Schema](TSPEC-XXX-table-schema.md)
- [Appendix](TSPEC-XXX-appendix.md)

## Contents

[[_TOC_]]

---

# Overview

This document outlines security considerations, threat analysis, and security controls for the [Service Name] microservice, aligned with:
- **SOC2 Type II** compliance requirements
- **IEC 62304** medical device software standards (if applicable)
- **GDPR** data protection regulations
- **Regional requirements** (AU, EU, US)

---

# Security Classification

## Data Classification

| Data Type | Classification | Regulation | Retention | Encryption |
| --------- | -------------- | ---------- | --------- | ---------- |
| User email addresses | PII | GDPR, SOC2 | Account lifetime + 7 years | At rest + in transit |
| Location coordinates | Sensitive PII | GDPR, SOC2 | 90 days rolling | At rest + in transit |
| Authentication tokens | Secret | SOC2 | Session duration | At rest + in transit |
| [Data type] | [Class] | [Regulation] | [Period] | [Method] |

## Service Classification

| Aspect | Classification | Rationale |
| ------ | -------------- | --------- |
| **Availability Requirement** | High / Medium / Low | [Impact if service unavailable] |
| **Integrity Requirement** | High / Medium / Low | [Impact if data corrupted] |
| **Confidentiality Requirement** | High / Medium / Low | [Sensitivity of data handled] |
| **IEC 62304 Safety Class** | A / B / C / N/A | [If applicable - risk to patient] |

---

# Threat Model

## STRIDE Analysis

### Spoofing (Identity)

| Threat | Likelihood | Impact | Mitigation | Residual Risk |
| ------ | ---------- | ------ | ---------- | ------------- |
| Attacker impersonates user | Medium | High | JWT signature verification, secure cookie, HTTPOnly flag | Low |
| Service-to-service impersonation | Low | High | IAM-based authentication, VPC networking | Low |
| Token theft via XSS | Medium | High | HTTPOnly cookies, CSP headers, input sanitization | Low |

### Tampering (Data)

| Threat | Likelihood | Impact | Mitigation | Residual Risk |
| ------ | ---------- | ------ | ---------- | ------------- |
| Request parameter manipulation | High | Medium | Request validation with Zod schemas, signature verification | Low |
| DynamoDB data modification | Low | High | IAM least-privilege, encryption at rest, audit logging | Low |
| In-transit data modification | Low | High | TLS 1.2+ for all connections | Low |

### Repudiation (Non-repudiation)

| Threat | Likelihood | Impact | Mitigation | Residual Risk |
| ------ | ---------- | ------ | ---------- | ------------- |
| User denies performing action | Medium | Medium | Comprehensive audit trail, immutable logs | Low |
| Insufficient audit data | Low | Medium | Detailed event logging with context, 7-year retention | Low |

### Information Disclosure (Confidentiality)

| Threat | Likelihood | Impact | Mitigation | Residual Risk |
| ------ | ---------- | ------ | ---------- | ------------- |
| Unauthorized data access | Medium | High | Role-based access control, ownership checks | Low |
| Data leakage via logs | Medium | High | PII masking in logs, CloudWatch encryption | Low |
| Database exposure | Low | Critical | VPC isolation (if needed), IAM policies, encryption | Low |
| API enumeration | High | Low | Generic error messages, rate limiting | Low |

### Denial of Service (Availability)

| Threat | Likelihood | Impact | Mitigation | Residual Risk |
| ------ | ---------- | ------ | ---------- | ------------- |
| API flooding | High | Medium | API Gateway throttling, WAF rules, rate limiting | Medium |
| Resource exhaustion | Medium | Medium | Lambda reserved concurrency limits, auto-scaling | Low |
| DynamoDB throttling | Low | Medium | On-demand billing, exponential backoff | Low |

### Elevation of Privilege (Authorization)

| Threat | Likelihood | Impact | Mitigation | Residual Risk |
| ------ | ---------- | ------ | ---------- | ------------- |
| Role escalation | Medium | High | Principle of least privilege, role validation on every request | Low |
| Horizontal privilege escalation | Medium | High | Ownership checks, organization boundaries | Low |
| Missing authorization check | Low | Critical | Code review process, security testing | Low |

---

# Security Controls

## Authentication

### User Authentication

| Control | Implementation | Compliance |
| ------- | -------------- | ---------- |
| **Token Type** | JWT with secure cookie or Authorization header | SOC2 |
| **Token Issuer** | ms-auth (TSPEC-103) | - |
| **Token Lifetime** | 24 hours (apps), 30 days (watches with refresh) | SOC2 |
| **Token Storage** | HTTPOnly, Secure, SameSite=Strict cookie | OWASP |
| **Token Revocation** | Check against revocation list in ms-auth | SOC2 |
| **Password Policy** | Min 8 chars, complexity requirements | SOC2 |
| **MFA** | Optional for users, required for admins | SOC2 |

### Service-to-Service Authentication

| Control | Implementation | Compliance |
| ------- | -------------- | ---------- |
| **Method** | IAM-based Lambda invocation | AWS Best Practice |
| **Permissions** | Least-privilege IAM policies | SOC2 |
| **Network** | VPC for sensitive services (if needed) | SOC2 |

## Authorization

### Role-Based Access Control (RBAC)

| Role | Permissions | Assigned To |
| ---- | ----------- | ----------- |
| global-admin | Full access across all organizations | Platform administrators |
| global-support | Read access + specific support functions | Customer support team |
| org-admin | Full access within own organization | Organization owners |
| user | Access to own resources only | Standard users |

**Implementation**:
```typescript
// Role check in every API handler
const userRoles = extractRolesFromToken(event);
if (!hasRequiredRole(userRoles, ['org-admin', 'global-admin'])) {
  throw new ForbiddenError('Insufficient permissions');
}
```

### Attribute-Based Access Control (ABAC)

Additional checks beyond roles:

- **Ownership**: User can only access their own resources
- **Organization**: User can only access resources in their organization(s)
- **Subscription**: User must have active subscription for premium features
- **Device Status**: Device must be active and registered

**Implementation**:
```typescript
// Ownership check
const resource = await repository.findById(resourceId);
if (resource.userId !== currentUserId) {
  throw new ForbiddenError('Access denied');
}
```

## Data Protection

### Encryption at Rest

| Data Store | Encryption | Key Management |
| ---------- | ---------- | -------------- |
| DynamoDB | AES-256 | AWS KMS (alias/spacetalk-general) |
| S3 (if used) | AES-256 | AWS KMS |
| CloudWatch Logs | AES-256 | AWS managed |
| Secrets Manager | AES-256 | AWS KMS |

### Encryption in Transit

| Connection | Protocol | Certificate |
| ---------- | -------- | ----------- |
| Client ↔ API Gateway | TLS 1.2+ | AWS Certificate Manager |
| Lambda ↔ DynamoDB | TLS 1.2+ | AWS managed |
| Lambda ↔ Other Services | TLS 1.2+ | AWS managed |
| Lambda ↔ External APIs | TLS 1.2+ | Verified certificates |

### Data Masking

**In Logs**:
```typescript
// PII is masked before logging
logger.info('User accessed resource', {
  userId: maskPII(userId),
  email: maskEmail(email),
  ipAddress: maskIP(ipAddress),
});

// Output: User accessed resource { userId: 'us***23', email: 'jo***@example.com', ipAddress: '192.***.*.***' }
```

**In Error Messages**:
- Never expose internal IDs or database keys
- Use generic error messages for authentication failures
- Sanitize stack traces in production

## Input Validation

### Request Validation

**Framework**: Zod schemas for all API inputs

**Validation Points**:
1. **API Gateway**: Basic format validation (request size, content-type)
2. **Lambda Handler**: Zod schema validation
3. **Business Logic**: Business rule validation

**Example**:
```typescript
// src/core/schemas/[entity].schema.ts
import { z } from 'zod';

export const Create[Entity]Schema = z.object({
  field1: z.string().min(1).max(256),
  field2: z.number().int().min(0).max(100),
  email: z.string().email(),
  // Prevent injection attacks
  field3: z.string().regex(/^[a-zA-Z0-9-_]+$/),
});

// In handler
const validatedInput = Create[Entity]Schema.parse(requestBody);
```

### SQL Injection Prevention

**N/A** - Using DynamoDB (NoSQL) with ElectroDB (parameterized queries)

### NoSQL Injection Prevention

**ElectroDB Protection**: All queries use parameterized values

**Additional Validation**: Strict type checking with TypeScript and Zod

### XSS Prevention

**Server-Side**:
- Input sanitization for any user-generated content
- Content-Security-Policy headers

**Client-Side** (app responsibility):
- Output encoding
- React/React Native default escaping

### CSRF Prevention

**API Protection**:
- SameSite=Strict on cookies
- Double-submit cookie pattern for state-changing operations
- Validate Origin/Referer headers

## Output Encoding

### API Responses

**Format**: JSON (automatically escapes special characters)

**Error Responses**: Sanitized to prevent information disclosure

```typescript
// ❌ Bad - Exposes internal details
return { error: error.stack };

// ✅ Good - Generic message
return { error: 'Internal server error', requestId: context.requestId };
```

## Audit Logging

### Audit Events

All security-relevant events are logged to ms-audit (TSPEC-101):

| Event Type | When Triggered | Data Captured |
| ---------- | -------------- | ------------- |
| Authentication | Login, logout, token refresh | userId, ipAddress, userAgent, success/failure |
| Authorization failure | Access denied | userId, resource, requiredRole, actualRoles |
| Data access (PII) | Read sensitive data | userId, resourceType, resourceId, timestamp |
| Data modification | Create/update/delete | userId, resourceType, resourceId, changes, timestamp |
| Configuration change | Feature flag, settings | userId, setting, oldValue, newValue, timestamp |
| Security event | Failed auth, suspicious activity | Details of the event |

### Audit Trail Integrity

- **Immutability**: Audit logs cannot be modified or deleted
- **Retention**: 7 years per SOC2 requirements
- **Encryption**: Encrypted at rest and in transit
- **Access Control**: Read-only access for auditors, restricted for admins

### Log Aggregation

**Platform**: DataDog

**Retention**:
- DEBUG/INFO logs: 30 days
- WARN logs: 90 days
- ERROR logs: 1 year
- Audit events: 7 years (in ms-audit, not DataDog)

## Rate Limiting & Throttling

### API Gateway Throttling

| Limit Type | Threshold | Scope |
| ---------- | --------- | ----- |
| Burst | 5000 requests | Account-wide |
| Steady-state | 10000 req/sec | Account-wide |

### Custom Rate Limiting

| Endpoint | Limit | Window | Scope | Implementation |
| -------- | ----- | ------ | ----- | -------------- |
| POST /auth/login | 5 attempts | 15 minutes | IP address | DynamoDB counter |
| POST /[resource] | 100 requests | 1 minute | userId | Token bucket in DynamoDB |
| GET /[resource] | 1000 requests | 1 minute | userId | API Gateway usage plan |

### DDoS Protection

**AWS Shield**: Standard (automatically enabled)

**AWS WAF**: Configured with rules for:
- IP rate limiting
- Geo-blocking (if required)
- Known bad bot signatures
- SQL injection patterns (defense in depth)

## Secrets Management

### Secrets Storage

| Secret Type | Storage | Rotation |
| ----------- | ------- | -------- |
| JWT signing key | AWS Secrets Manager | Every 90 days |
| External API keys | AWS Secrets Manager | Per vendor recommendation |
| Database encryption keys | AWS KMS | AWS managed rotation |
| [Other secret] | [Location] | [Frequency] |

### Secrets Access

**IAM Policy**: Least-privilege access to secrets

**Code Usage**:
```typescript
// ❌ Never hardcode secrets
const apiKey = 'abc123...';

// ✅ Retrieve from Secrets Manager
const apiKey = await getSecret('external-api-key');
```

**Environment Variables**: Never store secrets directly, only ARNs

## Secure Development

### Code Review

- **Requirement**: All code changes require peer review
- **Security Focus**: Review for OWASP Top 10 vulnerabilities
- **Tool**: GitLab merge requests with required approvals

### Static Analysis

| Tool | Purpose | Frequency |
| ---- | ------- | --------- |
| ESLint | Code quality, basic security | On commit |
| GitLab SAST | Security vulnerabilities | On merge to main |
| Snyk | Dependency vulnerabilities | Daily scan |

### Dependency Management

- **Automated Updates**: Renovate bot creates MRs for updates
- **Vulnerability Scanning**: Snyk monitors dependencies for CVEs
- **SOUP Tracking**: All dependencies tracked for IEC 62304 (if applicable)

### Security Testing

| Test Type | Tool | Frequency |
| --------- | ---- | --------- |
| Unit tests | Mocha | On commit |
| Security unit tests | Mocha (specific security tests) | On commit |
| DAST | [If applicable] | Before production deploy |
| Penetration testing | External vendor | Annually |

---

# Compliance Controls

## SOC2 Type II

| Control | Implementation | Evidence |
| ------- | -------------- | -------- |
| Access Control | RBAC with role validation | Audit logs of access attempts |
| Data Encryption | KMS encryption at rest, TLS in transit | AWS KMS audit logs, config |
| Audit Logging | Comprehensive audit trail | Audit logs with 7-year retention |
| Change Management | GitLab CI/CD with approvals | GitLab merge request history |
| Incident Response | Monitoring and alerting | PagerDuty alerts, incident logs |

## GDPR

| Requirement | Implementation | Location |
| ----------- | -------------- | -------- |
| Right to Access | API endpoint to retrieve user data | [Function name] |
| Right to Erasure | API endpoint to delete user data | [Function name] |
| Data Portability | Export user data in JSON format | [Function name] |
| Consent Management | Track consent in Klaviyo | Integration with ms-ecommerce |
| Data Minimization | Only collect necessary data | Schema design |
| Data Retention | Auto-delete per retention policy | DynamoDB TTL |

## IEC 62304 (if applicable)

| Requirement | Implementation | Location |
| ----------- | -------------- | -------- |
| Software Safety Class | [A/B/C] | Risk analysis document |
| SOUP Management | Dependency tracking and assessment | package.json, SOUP document |
| Risk Controls | [Controls based on risk analysis] | This document |
| Change Control | Version control with Git | GitLab |
| Problem Resolution | Issue tracking and resolution | GitLab issues |

---

# Incident Response

## Security Event Detection

| Event Type | Detection Method | Alert Channel | Response Time |
| ---------- | ---------------- | ------------- | ------------- |
| Failed authentication spike | DataDog monitor | PagerDuty | Immediate |
| Unauthorized access attempt | Audit log analysis | Slack + PagerDuty | 15 minutes |
| Data breach | Anomaly detection | PagerDuty + Email | Immediate |
| DDoS attack | CloudWatch metrics | PagerDuty | Immediate |
| Vulnerability disclosure | Vendor notification | Email | 24 hours |

## Response Procedures

### Data Breach Response

1. **Contain**: Revoke compromised credentials, block attacker IPs
2. **Assess**: Determine scope of breach, what data was accessed
3. **Notify**: Inform security team, management, and affected users
4. **Document**: Record all actions in incident log
5. **Remediate**: Fix vulnerability, prevent recurrence
6. **Report**: Notify regulators within 72 hours (GDPR requirement)

### Compromised Credentials

1. **Revoke**: Immediately revoke all sessions for affected user
2. **Notify**: Alert user via email
3. **Force Reset**: Require password reset on next login
4. **Investigate**: Review audit logs for unauthorized access
5. **Monitor**: Watch for further suspicious activity

### Vulnerability Response

| Severity | Response Time | Actions |
| -------- | ------------- | ------- |
| Critical | 24 hours | Hotfix deployment, immediate patching |
| High | 7 days | Scheduled patch in next sprint |
| Medium | 30 days | Include in regular release cycle |
| Low | 90 days | Include in regular release cycle |

---

# Security Testing

## Test Cases

### Authentication Tests

- [ ] Valid credentials authenticate successfully
- [ ] Invalid credentials are rejected
- [ ] Expired tokens are rejected
- [ ] Revoked tokens are rejected
- [ ] Token signature tampering is detected
- [ ] Missing authentication returns 401
- [ ] Rate limiting prevents brute force attacks

### Authorization Tests

- [ ] Users can only access their own resources
- [ ] Users can only access resources in their organization
- [ ] Role checks prevent privilege escalation
- [ ] Missing required role returns 403
- [ ] Admin users can access all resources
- [ ] Feature flags correctly restrict access

### Input Validation Tests

- [ ] Invalid input format is rejected (400)
- [ ] SQL injection attempts are blocked
- [ ] XSS payloads are sanitized
- [ ] Excessively long inputs are rejected
- [ ] Special characters are handled correctly
- [ ] Schema validation catches all invalid inputs

### Data Protection Tests

- [ ] PII is encrypted at rest
- [ ] PII is encrypted in transit
- [ ] PII is masked in logs
- [ ] Audit events are recorded for PII access
- [ ] Deleted data is actually removed (not just marked)

---

# Known Security Limitations

## Current Limitations

1. **Rate limiting**: Per-user rate limiting not implemented at API Gateway level (planned for Q[X])
2. **Geographic restrictions**: No IP-based geo-blocking (evaluate need)
3. **[Limitation]**: [Description and planned mitigation]

## Accepted Risks

| Risk | Likelihood | Impact | Acceptance Reason | Review Date |
| ---- | ---------- | ------ | ----------------- | ----------- |
| [Risk] | Low | Medium | Cost vs. benefit analysis | [Date] |

---

# Security Contacts

**Security Team**: security@spacetalk.co

**Chief Technology Officer**: sean.bryceland@spacetalk.co

**Head of Security**: [Name/Email]

**Vulnerability Reporting**: security@spacetalk.co

---

**Last Updated**: [Date]

**Next Security Review**: [Date - quarterly recommended]

**Document Owner**: Chief Technology Officer
