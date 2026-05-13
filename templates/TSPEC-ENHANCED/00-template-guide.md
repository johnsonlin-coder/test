# TSPEC Enhanced Template Guide

## Overview

This enhanced TSPEC template is designed for Spacetalk's serverless microservices architecture with:
- SOC2 compliance requirements
- IEC 62304 medical device software considerations
- Hexagonal architecture pattern (Adapters/Core/Infrastructure)
- SST deployment framework
- ElectroDB for data access
- Multi-region considerations

## Template Components

1. **TSPEC-XXX.md** - Main technical specification
2. **TSPEC-XXX-functions.md** - Detailed function specifications
3. **TSPEC-XXX-appendix.md** - Sample objects and additional details
4. **TSPEC-XXX-table-schema.md** - Single table DynamoDB schema definitions
5. **TSPEC-XXX-security.md** - Security considerations and threat model

## Using Claude to Populate Templates

This guide includes specialized prompts for Claude Code to help:
- Generate complete technical specifications from existing code
- Document functions and API endpoints
- Create test suites
- Maintain consistency across documentation

See the `claude-prompts.md` file for specific prompts.

## Template Philosophy

These templates balance:
- **Regulatory compliance** - Traceability for SOC2 and IEC 62304
- **Developer efficiency** - Easy to maintain and update
- **Architecture clarity** - Clear separation of concerns
- **Practical utility** - Actually useful for development teams

## Quick Start

1. Copy template files to your microservice `docs/` folder
2. Rename files with your TSPEC number (e.g., TSPEC-116)
3. Use the Claude prompts in `claude-prompts.md` to populate
4. Review and refine based on your specific service needs
