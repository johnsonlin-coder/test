# TSPEC Template Usage Guide

This guide explains how to use the TSPEC templates to document your microservices.

## Quick Start Options

### Option 1: Automated Generation (Recommended)

Use the `generate-tspec.sh` script to copy templates and automatically generate documentation:

```bash
cd /path/to/your/microservice
/path/to/architecture-design/templates/TSPEC-ENHANCED/generate-tspec.sh
```

**What it does:**
1. ✅ Validates your project structure (package.json, sst.config.ts, src/)
2. ✅ Creates `docs/` directory
3. ✅ Copies all TSPEC templates with proper naming (e.g., TSPEC-auth.md for ms-auth)
4. ✅ Copies prompt reference files to `docs/.prompts/`
5. ✅ (Optional) Runs Claude Code to auto-generate documentation

**Time to complete:** 2-3 minutes for full documentation

### Option 2: Manual Template Copy

Use the `copy-templates.sh` script to just copy templates without automation:

```bash
cd /path/to/your/microservice
/path/to/architecture-design/templates/TSPEC-ENHANCED/copy-templates.sh
```

**What it does:**
1. ✅ Creates `docs/` directory
2. ✅ Copies all TSPEC templates
3. ✅ Copies prompt reference files

Then manually run Claude prompts from `docs/.prompts/claude-prompts.md`

**Time to complete:** 2-3 hours for full documentation

### Option 3: Create Symlink for Easy Access

Make the scripts easily accessible from anywhere:

```bash
# Add to your shell profile (~/.zshrc or ~/.bashrc)
alias tspec-generate="/Users/sean/dev/platform-ms/architecture-design/templates/TSPEC-ENHANCED/generate-tspec.sh"
alias tspec-copy="/Users/sean/dev/platform-ms/architecture-design/templates/TSPEC-ENHANCED/copy-templates.sh"

# Reload shell
source ~/.zshrc

# Now use from any microservice directory
cd /path/to/ms-auth
tspec-generate
```

## Documentation Generation Workflow

### Phase 1: Core Documentation (30-60 minutes)

1. **Main TSPEC** (`TSPEC-{service}.md`)
   - Use Prompt #1 from `claude-prompts.md`
   - Generates: Business overview, architecture, infrastructure, deployment

2. **Functions Documentation** (`TSPEC-{service}-functions.md`)
   - Use Prompt #2 from `claude-prompts.md`
   - Generates: Detailed docs for each Lambda function

3. **Table Schema** (`TSPEC-{service}-table-schema.md`)
   - Use Prompt #3 from `claude-prompts.md`
   - Generates: DynamoDB schema, indexes, access patterns

4. **Security Documentation** (`TSPEC-{service}-security.md`)
   - Use Prompt #4 from `claude-prompts.md`
   - Generates: STRIDE analysis, threat model, controls

5. **API Examples** (`TSPEC-{service}-appendix.md`)
   - Use Prompt #5 from `claude-prompts.md`
   - Generates: Full request/response examples

### Phase 2: Test Automation (30-60 minutes)

Use prompts from `test-automation-prompts.md`:

6. **Complete Test Suite** - Prompt #1
7. **API Handler Tests** - Prompt #2
8. **Integration Tests** - Prompt #3
9. **Security Tests** - Prompt #4
10. **Code Coverage Analysis** - Prompt #7

### Phase 3: Improvements (15-30 minutes)

Use prompts from `improvement-identification-prompts.md`:

11. **Comprehensive Analysis** - Prompt #1
12. **Technical Debt** - Prompt #2
13. **Quick Wins** - Prompt #7

### Phase 4: Maintenance (Ongoing)

14. **Update After Changes** - Prompt #6 from `claude-prompts.md`
15. **OpenAPI Generation** - Prompt #7 from `claude-prompts.md`
16. **Audit for Completeness** - Prompt #8 from `claude-prompts.md`

## File Structure After Generation

```
your-microservice/
├── docs/
│   ├── TSPEC-{service}.md              # Main technical spec
│   ├── TSPEC-{service}-functions.md    # Function documentation
│   ├── TSPEC-{service}-table-schema.md # Database schema
│   ├── TSPEC-{service}-security.md     # Security & threats
│   ├── TSPEC-{service}-appendix.md     # API examples
│   ├── TSPEC-{service}-improvements.md # Tech debt tracking
│   └── .prompts/
│       ├── claude-prompts.md           # Documentation prompts
│       ├── test-automation-prompts.md  # Test generation prompts
│       └── improvement-identification-prompts.md  # Analysis prompts
├── src/
├── test/
├── sst.config.ts
└── package.json
```

## Using the Prompts with Claude Code

### Method 1: Copy-Paste Prompt

1. Open `docs/.prompts/claude-prompts.md`
2. Find the prompt you want (e.g., Prompt #1)
3. Copy the entire prompt text
4. Paste into Claude Code
5. Claude analyzes your codebase and generates documentation

### Method 2: Reference by File

```bash
# In Claude Code chat
Please run Prompt #1 from docs/.prompts/claude-prompts.md to generate the main TSPEC
```

### Method 3: Batch Processing

Create a file `generate-all.txt`:

```
Please process these prompts sequentially:

1. Prompt #1 from docs/.prompts/claude-prompts.md - Main TSPEC
2. Prompt #2 from docs/.prompts/claude-prompts.md - Functions
3. Prompt #3 from docs/.prompts/claude-prompts.md - Schema
4. Prompt #4 from docs/.prompts/claude-prompts.md - Security
5. Prompt #5 from docs/.prompts/claude-prompts.md - Examples

Provide a summary when complete.
```

Then: `claude chat -f generate-all.txt`

## Tips & Best Practices

### 1. Review and Refine

Claude generates 80-90% complete documentation. Always:
- ✅ Review generated content for accuracy
- ✅ Fill in [TBD] sections with specific details
- ✅ Validate code examples work
- ✅ Ensure security controls are comprehensive

### 2. Iterative Improvement

- Run Prompt #8 (Audit) after initial generation
- Use improvement prompts to identify gaps
- Re-run specific prompts as code evolves

### 3. Keep Documentation Updated

- Run Prompt #6 (Update) after significant code changes
- Update improvement status as work is completed
- Regenerate OpenAPI spec when endpoints change

### 4. Use for Onboarding

New team members should:
1. Read TSPEC-{service}.md first
2. Review TSPEC-{service}-functions.md for details
3. Check TSPEC-{service}-improvements.md for known issues

### 5. Use for Compliance

For audit preparation:
- TSPEC files map to SOC2, GDPR, IEC 62304 requirements
- Security doc includes STRIDE analysis
- Improvements tracking shows proactive risk management

## Example: Documenting ms-auth

```bash
# Navigate to ms-auth
cd /Users/sean/dev/platform-ms/ms-auth

# Run automated generation
/Users/sean/dev/platform-ms/architecture-design/templates/TSPEC-ENHANCED/generate-tspec.sh

# Follow the prompts:
# - Validates project structure ✓
# - Copies templates ✓
# - Asks if you want automated generation (y)
# - Runs Claude Code with all prompts
# - Generates complete documentation in 2-3 minutes

# Review generated docs
ls -la docs/
# TSPEC-auth.md
# TSPEC-auth-functions.md
# TSPEC-auth-table-schema.md
# TSPEC-auth-security.md
# TSPEC-auth-appendix.md
# TSPEC-auth-improvements.md

# Generate tests
# Use prompts from docs/.prompts/test-automation-prompts.md
```

## Troubleshooting

### Script fails: "package.json not found"

You're not in a microservice root directory. Navigate to the service root:

```bash
cd /Users/sean/dev/platform-ms/ms-auth
```

### Script fails: "sst.config.ts not found"

This service isn't using SST. You may need to adapt the templates or use manual documentation.

### Claude can't find prompt files

Ensure you've copied templates first:

```bash
/path/to/copy-templates.sh
ls docs/.prompts/  # Should show all prompt files
```

### Generated docs have many [TBD] sections

This is normal. Fill these in manually:
- Business-specific requirements
- Exact performance SLAs
- Specific compliance mappings
- Custom security controls

### Want to regenerate a specific section

1. Delete the section in the markdown file
2. Re-run the specific prompt
3. Copy the generated section back

## Support

For issues with:
- **Templates**: Check `/Users/sean/dev/platform-ms/architecture-design/templates/TSPEC-ENHANCED/README.md`
- **Scripts**: Check script output for specific error messages
- **Claude Code**: Run `claude --help` or check Claude Code documentation

## Next Steps

1. ✅ Choose Option 1 or 2 above to get started
2. ✅ Generate documentation for a pilot service (recommend ms-auth)
3. ✅ Review and refine the output
4. ✅ Share with team for feedback
5. ✅ Roll out to remaining services

---

**Estimated Time Investment:**
- Initial setup: 5 minutes
- Per service (automated): 2-3 minutes copy + 30-60 minutes review
- Per service (manual): 2-3 hours total
- ROI: Comprehensive docs that save 10+ hours per onboarding, improve compliance posture, and enable better architectural decisions
