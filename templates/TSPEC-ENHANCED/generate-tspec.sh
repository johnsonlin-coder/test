#!/bin/bash

# TSPEC Documentation Generator
# This script copies templates and processes Claude prompts to generate technical specification documentation
# Usage: Run from the root of your microservice repository

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$(pwd)/docs"
SERVICE_NAME=$(basename "$(pwd)")

# Extract service name from directory (e.g., ms-auth -> auth)
if [[ $SERVICE_NAME == ms-* ]]; then
    SHORT_NAME="${SERVICE_NAME}"
else
    SHORT_NAME="$SERVICE_NAME"
fi

echo -e "${BLUE}======================================${NC}"
echo -e "${BLUE}TSPEC Documentation Generator${NC}"
echo -e "${BLUE}======================================${NC}"
echo ""
echo -e "Service: ${GREEN}${SERVICE_NAME}${NC}"
echo -e "Short name: ${GREEN}${SHORT_NAME}${NC}"
echo -e "Target directory: ${GREEN}${TARGET_DIR}${NC}"
echo ""

# Function to print step headers
print_step() {
    echo ""
    echo -e "${YELLOW}▶ $1${NC}"
}

# Function to print success
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# Function to print error
print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Check prerequisites
print_step "Step 1: Checking prerequisites"

if [ ! -f "package.json" ]; then
    print_error "package.json not found. Are you in a microservice root directory?"
    exit 1
fi
print_success "Found package.json"

if [ ! -f "sst.config.ts" ]; then
    print_error "sst.config.ts not found. This doesn't appear to be an SST project."
    exit 1
fi
print_success "Found sst.config.ts"

if [ ! -d "src" ]; then
    print_error "src/ directory not found."
    exit 1
fi
print_success "Found src/ directory"

# Create docs directory
print_step "Step 2: Setting up documentation directory"

if [ -d "$TARGET_DIR" ]; then
    echo -e "${YELLOW}docs/ directory already exists${NC}"
    read -p "Do you want to continue? Existing TSPEC files will be overwritten. (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_error "Cancelled by user"
        exit 1
    fi
else
    mkdir -p "$TARGET_DIR"
    print_success "Created docs/ directory"
fi

# Copy template files
print_step "Step 3: Copying TSPEC templates"

# Copy and rename main templates
cp "$TEMPLATE_DIR/TSPEC-XXX.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}.md"
print_success "Copied TSPEC-${SHORT_NAME}.md"

cp "$TEMPLATE_DIR/TSPEC-XXX-functions.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-functions.md"
print_success "Copied TSPEC-${SHORT_NAME}-functions.md"

cp "$TEMPLATE_DIR/TSPEC-XXX-table-schema.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-table-schema.md"
print_success "Copied TSPEC-${SHORT_NAME}-table-schema.md"

cp "$TEMPLATE_DIR/TSPEC-XXX-security.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-security.md"
print_success "Copied TSPEC-${SHORT_NAME}-security.md"

cp "$TEMPLATE_DIR/TSPEC-XXX-appendix.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-appendix.md"
print_success "Copied TSPEC-${SHORT_NAME}-appendix.md"

cp "$TEMPLATE_DIR/TSPEC-XXX-improvements.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-improvements.md"
print_success "Copied TSPEC-${SHORT_NAME}-improvements.md"

# Copy prompt files for reference
mkdir -p "$TARGET_DIR/.prompts"
cp "$TEMPLATE_DIR/claude-prompts.md" "$TARGET_DIR/.prompts/"
cp "$TEMPLATE_DIR/test-automation-prompts.md" "$TARGET_DIR/.prompts/"
cp "$TEMPLATE_DIR/improvement-identification-prompts.md" "$TARGET_DIR/.prompts/"
print_success "Copied prompt reference files to docs/.prompts/"

echo ""
echo -e "${BLUE}======================================${NC}"
echo -e "${BLUE}Documentation Generation Workflow${NC}"
echo -e "${BLUE}======================================${NC}"
echo ""
echo "The templates have been copied. Now we'll process through the Claude prompts"
echo "to generate your documentation automatically."
echo ""
echo -e "${YELLOW}Note: This requires Claude Code CLI to be available.${NC}"
echo ""
read -p "Do you want to continue with automated generation? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo ""
    print_success "Templates copied successfully!"
    echo ""
    echo "To manually generate documentation, reference the prompts in:"
    echo "  docs/.prompts/claude-prompts.md"
    echo "  docs/.prompts/test-automation-prompts.md"
    echo "  docs/.prompts/improvement-identification-prompts.md"
    echo ""
    exit 0
fi

# Check if claude command is available
if ! command -v claude &> /dev/null; then
    print_error "Claude Code CLI not found. Please install it first."
    echo ""
    echo "Manual generation instructions:"
    echo "1. Open Claude Code in this directory"
    echo "2. Reference prompts in docs/.prompts/"
    echo "3. Run each prompt sequentially"
    exit 1
fi

# Create a prompt file for Claude
PROMPT_FILE=$(mktemp)
cat > "$PROMPT_FILE" << EOF
I need you to generate technical specification documentation for this microservice.

The TSPEC templates have been copied to docs/ directory. Please process through the following prompts in order:

**Prompt #1: Generate Main Technical Specification**
Please analyze this codebase and generate the main technical specification in docs/TSPEC-${SHORT_NAME}.md by:
- Analyzing sst.config.ts for infrastructure
- Analyzing package.json for dependencies
- Analyzing src/ for architecture patterns
- Identifying all Lambda functions
- Documenting data flows and interactions
- Following the template structure in docs/TSPEC-${SHORT_NAME}.md

Reference: docs/.prompts/claude-prompts.md - Prompt #1

**Prompt #2: Document All Lambda Functions**
Please document all Lambda functions in docs/TSPEC-${SHORT_NAME}-functions.md by analyzing each handler in src/functions/

Reference: docs/.prompts/claude-prompts.md - Prompt #2

**Prompt #3: Document DynamoDB Table Schema**
Please document the DynamoDB schema in docs/TSPEC-${SHORT_NAME}-table-schema.md by analyzing ElectroDB entities

Reference: docs/.prompts/claude-prompts.md - Prompt #3

**Prompt #4: Generate Security Documentation**
Please generate security documentation in docs/TSPEC-${SHORT_NAME}-security.md including STRIDE threat analysis

Reference: docs/.prompts/claude-prompts.md - Prompt #4

**Prompt #5: Generate API Examples and Appendix**
Please generate API examples in docs/TSPEC-${SHORT_NAME}-appendix.md

Reference: docs/.prompts/claude-prompts.md - Prompt #5

After completing these, please provide a summary of what was documented.
EOF

print_step "Step 4: Running Claude Code to generate documentation"
echo ""
echo "This will take 2-3 minutes as Claude analyzes your codebase..."
echo ""

# Run Claude with the prompts
claude chat -f "$PROMPT_FILE"

# Cleanup
rm "$PROMPT_FILE"

echo ""
echo -e "${BLUE}======================================${NC}"
echo -e "${GREEN}Documentation Generation Complete!${NC}"
echo -e "${BLUE}======================================${NC}"
echo ""
echo "Generated files:"
echo "  📄 docs/TSPEC-${SHORT_NAME}.md"
echo "  📄 docs/TSPEC-${SHORT_NAME}-functions.md"
echo "  📄 docs/TSPEC-${SHORT_NAME}-table-schema.md"
echo "  📄 docs/TSPEC-${SHORT_NAME}-security.md"
echo "  📄 docs/TSPEC-${SHORT_NAME}-appendix.md"
echo "  📄 docs/TSPEC-${SHORT_NAME}-improvements.md"
echo ""
echo "Next steps:"
echo "  1. Review the generated documentation"
echo "  2. Fill in any [TBD] sections"
echo "  3. Run test generation: See docs/.prompts/test-automation-prompts.md"
echo "  4. Run improvement analysis: See docs/.prompts/improvement-identification-prompts.md"
echo ""
echo "To generate OpenAPI spec, use Prompt #7 from docs/.prompts/claude-prompts.md"
echo ""
