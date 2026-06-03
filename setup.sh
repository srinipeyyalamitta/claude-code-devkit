#!/usr/bin/env bash
# ============================================================
# Claude Code Devkit — Interactive Setup
# ============================================================
# Run this from your project root to set up the devkit.
#
# Usage:
#   bash path/to/claude-code-devkit/setup.sh
#
# This will:
#   1. Ask which components you want
#   2. Copy them to your project
#   3. Help you customize the key files
# ============================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(pwd)"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo ""
echo -e "${BLUE}============================================${NC}"
echo -e "${BLUE}  Claude Code Devkit — Setup${NC}"
echo -e "${BLUE}============================================${NC}"
echo ""
echo -e "Project directory: ${YELLOW}$PROJECT_DIR${NC}"
echo -e "Devkit source:     ${YELLOW}$SCRIPT_DIR${NC}"
echo ""

# -----------------------------------------------------------
# Step 1: Check this is a project directory
# -----------------------------------------------------------

if [ ! -f "$PROJECT_DIR/package.json" ] && [ ! -f "$PROJECT_DIR/go.mod" ] && [ ! -f "$PROJECT_DIR/Cargo.toml" ] && [ ! -f "$PROJECT_DIR/pyproject.toml" ]; then
  echo -e "${YELLOW}⚠️  No package.json, go.mod, Cargo.toml, or pyproject.toml found.${NC}"
  echo -e "${YELLOW}   Are you sure this is your project root?${NC}"
  echo ""
  read -p "Continue anyway? (y/n): " CONTINUE
  if [ "$CONTINUE" != "y" ]; then
    echo "Setup cancelled."
    exit 0
  fi
fi

# -----------------------------------------------------------
# Step 2: Choose setup level
# -----------------------------------------------------------

echo -e "${BLUE}Setup options:${NC}"
echo ""
echo "  1. Minimal  — CLAUDE.md template + code-reviewer + lifecycle-auditor (3 items)"
echo "  2. Standard — All agents + skills + scripts + hooks (recommended)"
echo "  3. Complete — Everything including templates (backlog, RCA, doc-deps)"
echo "  4. Custom   — Pick and choose"
echo ""

read -p "Choose (1-4) [2]: " LEVEL
LEVEL=${LEVEL:-2}

# -----------------------------------------------------------
# Step 3: Create directories if needed
# -----------------------------------------------------------

mkdir -p "$PROJECT_DIR/.claude/agents"
mkdir -p "$PROJECT_DIR/.claude/skills"
mkdir -p "$PROJECT_DIR/.claude/scripts"
mkdir -p "$PROJECT_DIR/docs/rca"

# -----------------------------------------------------------
# Step 4: Copy files based on level
# -----------------------------------------------------------

copy_agents() {
  local agents=("$@")
  for agent in "${agents[@]}"; do
    if [ -f "$SCRIPT_DIR/agents/$agent.md" ]; then
      cp "$SCRIPT_DIR/agents/$agent.md" "$PROJECT_DIR/.claude/agents/"
      echo -e "  ${GREEN}✅${NC} agents/$agent.md"
    fi
  done
}

copy_skills() {
  local skills=("$@")
  for skill in "${skills[@]}"; do
    if [ -f "$SCRIPT_DIR/skills/$skill.md" ]; then
      cp "$SCRIPT_DIR/skills/$skill.md" "$PROJECT_DIR/.claude/skills/"
      echo -e "  ${GREEN}✅${NC} skills/$skill.md"
    fi
  done
}

case $LEVEL in
  1)
    echo ""
    echo -e "${BLUE}Setting up MINIMAL...${NC}"
    copy_agents "code-reviewer" "lifecycle-auditor" "rca-analyst"
    copy_skills "lifecycle" "ship"

    # CLAUDE.md template
    if [ ! -f "$PROJECT_DIR/CLAUDE.md" ]; then
      cp "$SCRIPT_DIR/templates/CLAUDE.md.template" "$PROJECT_DIR/CLAUDE.md"
      echo -e "  ${GREEN}✅${NC} CLAUDE.md (from template — edit it!)"
    else
      echo -e "  ${YELLOW}⚠️${NC}  CLAUDE.md already exists — skipped"
    fi
    ;;

  2)
    echo ""
    echo -e "${BLUE}Setting up STANDARD...${NC}"

    # All agents
    echo "Agents:"
    for agent_file in "$SCRIPT_DIR/agents/"*.md; do
      agent=$(basename "$agent_file")
      cp "$agent_file" "$PROJECT_DIR/.claude/agents/"
      echo -e "  ${GREEN}✅${NC} agents/$agent"
    done

    # All skills
    echo "Skills:"
    for skill_file in "$SCRIPT_DIR/skills/"*.md; do
      skill=$(basename "$skill_file")
      cp "$skill_file" "$PROJECT_DIR/.claude/skills/"
      echo -e "  ${GREEN}✅${NC} skills/$skill"
    done

    # Scripts
    echo "Scripts:"
    cp "$SCRIPT_DIR/scripts/safety-check.js" "$PROJECT_DIR/.claude/scripts/"
    echo -e "  ${GREEN}✅${NC} scripts/safety-check.js"
    cp "$SCRIPT_DIR/scripts/doc-check.js" "$PROJECT_DIR/.claude/scripts/"
    echo -e "  ${GREEN}✅${NC} scripts/doc-check.js"

    # Hooks
    echo "Hooks:"
    if [ ! -f "$PROJECT_DIR/.claude/settings.local.json" ]; then
      cp "$SCRIPT_DIR/hooks/settings.local.json" "$PROJECT_DIR/.claude/settings.local.json"
      echo -e "  ${GREEN}✅${NC} .claude/settings.local.json"
    else
      echo -e "  ${YELLOW}⚠️${NC}  .claude/settings.local.json already exists — skipped"
    fi

    # CLAUDE.md template
    if [ ! -f "$PROJECT_DIR/CLAUDE.md" ]; then
      cp "$SCRIPT_DIR/templates/CLAUDE.md.template" "$PROJECT_DIR/CLAUDE.md"
      echo -e "  ${GREEN}✅${NC} CLAUDE.md (from template — edit it!)"
    else
      echo -e "  ${YELLOW}⚠️${NC}  CLAUDE.md already exists — skipped"
    fi
    ;;

  3)
    echo ""
    echo -e "${BLUE}Setting up COMPLETE...${NC}"

    # Run standard first
    bash "$SCRIPT_DIR/setup.sh" --internal-level-2
    # The internal call won't work perfectly, so just copy everything:

    # All agents
    echo "Agents:"
    for agent_file in "$SCRIPT_DIR/agents/"*.md; do
      agent=$(basename "$agent_file")
      cp "$agent_file" "$PROJECT_DIR/.claude/agents/"
      echo -e "  ${GREEN}✅${NC} agents/$agent"
    done

    # All skills
    echo "Skills:"
    for skill_file in "$SCRIPT_DIR/skills/"*.md; do
      skill=$(basename "$skill_file")
      cp "$skill_file" "$PROJECT_DIR/.claude/skills/"
      echo -e "  ${GREEN}✅${NC} skills/$skill"
    done

    # Scripts
    echo "Scripts:"
    cp "$SCRIPT_DIR/scripts/safety-check.js" "$PROJECT_DIR/.claude/scripts/"
    echo -e "  ${GREEN}✅${NC} scripts/safety-check.js"
    cp "$SCRIPT_DIR/scripts/doc-check.js" "$PROJECT_DIR/.claude/scripts/"
    echo -e "  ${GREEN}✅${NC} scripts/doc-check.js"

    # Hooks
    echo "Hooks:"
    cp "$SCRIPT_DIR/hooks/settings.local.json" "$PROJECT_DIR/.claude/settings.local.json"
    echo -e "  ${GREEN}✅${NC} .claude/settings.local.json"

    # CLAUDE.md template
    if [ ! -f "$PROJECT_DIR/CLAUDE.md" ]; then
      cp "$SCRIPT_DIR/templates/CLAUDE.md.template" "$PROJECT_DIR/CLAUDE.md"
      echo -e "  ${GREEN}✅${NC} CLAUDE.md (from template — edit it!)"
    else
      echo -e "  ${YELLOW}⚠️${NC}  CLAUDE.md already exists — skipped"
    fi

    # Templates
    echo "Templates:"
    if [ ! -f "$PROJECT_DIR/docs/BACKLOG.md" ]; then
      cp "$SCRIPT_DIR/templates/BACKLOG.md" "$PROJECT_DIR/docs/BACKLOG.md"
      echo -e "  ${GREEN}✅${NC} docs/BACKLOG.md"
    else
      echo -e "  ${YELLOW}⚠️${NC}  docs/BACKLOG.md already exists — skipped"
    fi

    cp "$SCRIPT_DIR/templates/DOC_DEPENDENCY_MAP.md" "$PROJECT_DIR/docs/"
    echo -e "  ${GREEN}✅${NC} docs/DOC_DEPENDENCY_MAP.md"
    cp "$SCRIPT_DIR/templates/.doc-deps.json" "$PROJECT_DIR/docs/"
    echo -e "  ${GREEN}✅${NC} docs/.doc-deps.json"

    cp "$SCRIPT_DIR/templates/rca/INDEX.md" "$PROJECT_DIR/docs/rca/"
    echo -e "  ${GREEN}✅${NC} docs/rca/INDEX.md"
    cp "$SCRIPT_DIR/templates/rca/RCA_TEMPLATE.md" "$PROJECT_DIR/docs/rca/"
    echo -e "  ${GREEN}✅${NC} docs/rca/RCA_TEMPLATE.md"
    ;;

  4)
    echo ""
    echo -e "${BLUE}Custom setup — pick and choose:${NC}"
    echo ""

    # Agents
    echo -e "${BLUE}Agents (y/n for each):${NC}"
    for agent_file in "$SCRIPT_DIR/agents/"*.md; do
      agent=$(basename "$agent_file" .md)
      read -p "  Include $agent? (y/n) [y]: " INCLUDE
      INCLUDE=${INCLUDE:-y}
      if [ "$INCLUDE" = "y" ]; then
        cp "$agent_file" "$PROJECT_DIR/.claude/agents/"
        echo -e "    ${GREEN}✅${NC} Copied"
      fi
    done

    echo ""

    # Skills
    echo -e "${BLUE}Skills (y/n for each):${NC}"
    for skill_file in "$SCRIPT_DIR/skills/"*.md; do
      skill=$(basename "$skill_file" .md)
      read -p "  Include $skill? (y/n) [y]: " INCLUDE
      INCLUDE=${INCLUDE:-y}
      if [ "$INCLUDE" = "y" ]; then
        cp "$skill_file" "$PROJECT_DIR/.claude/skills/"
        echo -e "    ${GREEN}✅${NC} Copied"
      fi
    done

    echo ""

    # Scripts
    echo -e "${BLUE}Scripts:${NC}"
    read -p "  Include safety-check.js? (y/n) [y]: " INCLUDE
    INCLUDE=${INCLUDE:-y}
    if [ "$INCLUDE" = "y" ]; then
      cp "$SCRIPT_DIR/scripts/safety-check.js" "$PROJECT_DIR/.claude/scripts/"
      echo -e "    ${GREEN}✅${NC} Copied"
    fi

    read -p "  Include doc-check.js? (y/n) [y]: " INCLUDE
    INCLUDE=${INCLUDE:-y}
    if [ "$INCLUDE" = "y" ]; then
      cp "$SCRIPT_DIR/scripts/doc-check.js" "$PROJECT_DIR/.claude/scripts/"
      echo -e "    ${GREEN}✅${NC} Copied"
    fi
    ;;
esac

# -----------------------------------------------------------
# Step 5: Next steps
# -----------------------------------------------------------

echo ""
echo -e "${BLUE}============================================${NC}"
echo -e "${BLUE}  Setup Complete!${NC}"
echo -e "${BLUE}============================================${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo ""
echo "  1. Edit CLAUDE.md — fill in your project details"
echo "     (project name, tech stack, business rules, design tokens)"
echo ""
echo "  2. Customize .claude/scripts/safety-check.js"
echo "     (add your project's blocked patterns)"
echo ""
echo "  3. Edit .claude/settings.local.json"
echo "     (update paths, adjust hooks for your stack)"
echo ""
echo "  4. Set up the doc dependency map:"
echo "     - Edit docs/.doc-deps.json with your project's source→doc mappings"
echo "     - Edit docs/DOC_DEPENDENCY_MAP.md (human-readable version)"
echo ""
echo "  5. Populate docs/BACKLOG.md with your current work items"
echo ""
echo "  6. Restart Claude Code to load the new agents, skills, and hooks"
echo ""
echo -e "${GREEN}Done! Happy building. 🚀${NC}"
