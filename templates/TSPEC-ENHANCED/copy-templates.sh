#!/bin/bash

# TSPEC Template Copier
# Simple script to copy TSPEC templates to your microservice
# Usage: Run from the root of your microservice repository

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$(pwd)/docs"
SERVICE_NAME=$(basename "$(pwd)")

# Extract service name
if [[ $SERVICE_NAME == ms-* ]]; then
    SHORT_NAME="${SERVICE_NAME}"
else
    SHORT_NAME="$SERVICE_NAME"
fi

echo -e "${BLUE}Copying TSPEC templates for: ${GREEN}${SERVICE_NAME}${NC}"

# Create docs directory
mkdir -p "$TARGET_DIR/.prompts"

# Copy templates
cp "$TEMPLATE_DIR/TSPEC-XXX.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}.md"
cp "$TEMPLATE_DIR/TSPEC-XXX-functions.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-functions.md"
cp "$TEMPLATE_DIR/TSPEC-XXX-table-schema.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-table-schema.md"
cp "$TEMPLATE_DIR/TSPEC-XXX-security.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-security.md"
cp "$TEMPLATE_DIR/TSPEC-XXX-appendix.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-appendix.md"
cp "$TEMPLATE_DIR/TSPEC-XXX-improvements.md" "$TARGET_DIR/TSPEC-${SHORT_NAME}-improvements.md"

# Copy prompt references
cp "$TEMPLATE_DIR/claude-prompts.md" "$TARGET_DIR/.prompts/"
cp "$TEMPLATE_DIR/test-automation-prompts.md" "$TARGET_DIR/.prompts/"
cp "$TEMPLATE_DIR/improvement-identification-prompts.md" "$TARGET_DIR/.prompts/"

echo -e "${GREEN}✓ Templates copied successfully!${NC}"
echo ""
echo "Generated files in docs/:"
echo "  📄 TSPEC-${SHORT_NAME}.md"
echo "  📄 TSPEC-${SHORT_NAME}-functions.md"
echo "  📄 TSPEC-${SHORT_NAME}-table-schema.md"
echo "  📄 TSPEC-${SHORT_NAME}-security.md"
echo "  📄 TSPEC-${SHORT_NAME}-appendix.md"
echo "  📄 TSPEC-${SHORT_NAME}-improvements.md"
echo "  📁 .prompts/ (reference prompts)"
echo ""
echo "Next steps:"
echo "  1. Open docs/.prompts/claude-prompts.md"
echo "  2. Use Prompt #1 to generate main TSPEC"
echo "  3. Use Prompts #2-5 to complete documentation"
echo ""
