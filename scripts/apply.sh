#!/bin/bash

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

usage() {
  echo ""
  echo "Usage: ./scripts/apply.sh <cli>"
  echo ""
  echo "Available CLIs:"
  echo "  claude      - Apply to Claude Code (.claude/)"
  echo "  gemini      - Apply to Gemini CLI (.gemini/)"
  echo "  codex       - Apply to Codex CLI (~/.codex/prompts/)"
  echo ""
  echo "Example:"
  echo "  ./scripts/apply.sh claude"
  echo "  ./scripts/apply.sh gemini"
  echo ""
  exit 1
}

md_to_toml() {
  local input_file="$1"
  local description=""
  local prompt=""
  local in_frontmatter=false
  local after_frontmatter=false

  while IFS= read -r line; do
    if [[ "$line" == "---" ]]; then
      if [[ "$in_frontmatter" == false ]]; then
        in_frontmatter=true
      else
        in_frontmatter=false
        after_frontmatter=true
      fi
      continue
    fi

    if [[ "$in_frontmatter" == true ]] && [[ "$line" =~ ^description: ]]; then
      description=$(echo "$line" | sed 's/description: *//')
    elif [[ "$after_frontmatter" == true ]]; then
      prompt+="$line"$'\n'
    fi
  done < "$input_file"

  # Output TOML
  echo "description = \"$description\""
  echo 'prompt = """'
  echo -n "$prompt"
  echo '"""'
}

apply_claude() {
  echo -e "${BLUE}🔄 Applying to Claude Code...${NC}\n"

  # Commands
  echo -e "${BLUE}📁 Commands:${NC}"
  mkdir -p .claude/commands
  for file in .ai/commands/*.md; do
    filename=$(basename "$file")
    cp "$file" ".claude/commands/$filename"
    echo -e "  ${GREEN}✓${NC} $filename → .claude/commands/$filename"
  done

  # Agents
  echo -e "\n${BLUE}🤖 Agents:${NC}"
  mkdir -p .claude/agents
  for file in .ai/agents/*.md; do
    filename=$(basename "$file")
    cp "$file" ".claude/agents/$filename"
    echo -e "  ${GREEN}✓${NC} $filename → .claude/agents/$filename"
  done

  # Skills (need folder structure)
  echo -e "\n${BLUE}⚡ Skills:${NC}"
  mkdir -p .claude/skills
  for file in .ai/skills/*.md; do
    filename=$(basename "$file" .md)
    mkdir -p ".claude/skills/$filename"
    cp "$file" ".claude/skills/$filename/SKILL.md"
    echo -e "  ${GREEN}✓${NC} $filename.md → .claude/skills/$filename/SKILL.md"
  done

  # Templates
  echo -e "\n${BLUE}📄 Templates:${NC}"
  mkdir -p .claude/templates
  cp -r .ai/templates/* .claude/templates/
  echo -e "  ${GREEN}✓${NC} templates/ → .claude/templates/"

  echo -e "\n${GREEN}✅ Successfully applied to .claude/${NC}\n"
}

apply_gemini() {
  echo -e "${BLUE}🔄 Applying to Gemini CLI...${NC}\n"

  # Commands (convert to TOML)
  echo -e "${BLUE}📁 Commands:${NC}"
  mkdir -p .gemini/commands
  for file in .ai/commands/*.md; do
    filename=$(basename "$file" .md)
    md_to_toml "$file" > ".gemini/commands/$filename.toml"
    echo -e "  ${GREEN}✓${NC} $filename.md → .gemini/commands/$filename.toml"
  done

  # Templates
  echo -e "\n${BLUE}📄 Templates:${NC}"
  mkdir -p .gemini/templates
  cp -r .ai/templates/* .gemini/templates/
  echo -e "  ${GREEN}✓${NC} templates/ → .gemini/templates/"

  echo -e "\n${YELLOW}ℹ️  Note: Gemini CLI doesn't officially support agents/skills${NC}"
  echo -e "${GREEN}✅ Successfully applied to .gemini/${NC}\n"
}

apply_codex() {
  echo -e "${BLUE}🔄 Applying to Codex CLI...${NC}\n"

  # Commands (to user home)
  codex_dir="$HOME/.codex/prompts"
  echo -e "${BLUE}📁 Commands:${NC}"
  mkdir -p "$codex_dir"
  for file in .ai/commands/*.md; do
    filename=$(basename "$file")
    cp "$file" "$codex_dir/$filename"
    echo -e "  ${GREEN}✓${NC} $filename → ~/.codex/prompts/$filename"
  done

  # Templates
  codex_templates_dir="$HOME/.codex/templates"
  echo -e "\n${BLUE}📄 Templates:${NC}"
  mkdir -p "$codex_templates_dir"
  cp -r .ai/templates/* "$codex_templates_dir/"
  echo -e "  ${GREEN}✓${NC} templates/ → ~/.codex/templates/"

  echo -e "\n${YELLOW}ℹ️  Note: For agents, create AGENTS.md at your project root${NC}"
  echo -e "${GREEN}✅ Successfully applied to ~/.codex/prompts/${NC}\n"
}

# Main
if [[ $# -eq 0 ]]; then
  usage
fi

CLI="$1"

# Check if .ai folder exists
if [[ ! -d ".ai" ]]; then
  echo -e "${RED}❌ .ai/ folder not found in current directory${NC}"
  exit 1
fi

case "$CLI" in
  claude)
    apply_claude
    ;;
  gemini)
    apply_gemini
    ;;
  codex)
    apply_codex
    ;;
  *)
    echo -e "${RED}❌ Unknown CLI: $CLI${NC}"
    usage
    ;;
esac
