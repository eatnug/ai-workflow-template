# AI Workflow Template

CLI-agnostic AI workflow template for Claude Code, Gemini CLI, and Codex CLI.

## 🚀 Quick Start

```bash
# 1. Clone or copy this template
git clone https://github.com/eatnug/ai-workflow-template my-project
cd my-project

# 2. Apply to your preferred CLI
./scripts/apply.sh claude
# or
./scripts/apply.sh gemini
# or
./scripts/apply.sh codex

# 3. Start coding!
claude    # or gemini-cli, or codex
```

## 📁 Structure

```
.ai/                    # ← CLI-agnostic source (commit this)
├── commands/           # Slash commands
├── agents/             # Sub-agents
└── skills/             # Skills

.claude/                # ← Generated (add to .gitignore)
.gemini/                # ← Generated (add to .gitignore)
~/.codex/prompts/       # ← Generated (user-level)
```

## 🎯 What's Included

**Commands** (6):
- `/spec` - Create feature specification
- `/plan` - Create implementation plan
- `/implement` - Execute implementation with TDD
- `/validate` - Run comprehensive validation
- `/consolidate-kb` - Update knowledge base
- `/brainstorm` - Brainstorm solutions

**Agents** (5):
- feature-planner
- code-implementer
- codebase-explorer
- doc-maintainer
- quality-checker

**Skills** (5):
- architecture-guard
- codebase-conventions
- convention-enforcer
- docs-conventions
- sync-keeper

## 🔄 Applying to Different CLIs

### Claude Code
```bash
./scripts/apply.sh claude
```
Creates `.claude/` with commands, agents, and skills.

### Gemini CLI
```bash
./scripts/apply.sh gemini
```
Creates `.gemini/` with commands (converted to TOML).

Note: Gemini doesn't officially support agents/skills.

### Codex CLI
```bash
./scripts/apply.sh codex
```
Copies commands to `~/.codex/prompts/` (user-level).

For project-specific agents, manually create `AGENTS.md`.

## 🎨 Customization

1. Edit files in `.ai/` folder
2. Re-run `./scripts/apply.sh <cli>`

### File Format

All `.ai/` files use Markdown with frontmatter:

```markdown
---
description: Short description
---

# Your Content

Prompt goes here...
```

## 📝 Recommended .gitignore

```gitignore
# AI CLI folders (generated from .ai/)
.claude/
.gemini/

# Keep the source
# .ai/
# scripts/
```

## 🤝 Sharing Your Workflow

1. Customize `.ai/` files for your workflow
2. Push to GitHub
3. Others can clone and use:

```bash
git clone your-repo my-project
cd my-project
./scripts/apply.sh claude
```

## 🛠️ Requirements

- Bash (no other dependencies!)
- One of: Claude Code, Gemini CLI, or Codex CLI

## 📚 Learn More

- [Claude Code](https://code.claude.com)
- [Gemini CLI](https://github.com/google-gemini/gemini-cli)
- [Codex CLI](https://developers.openai.com/codex/cli)

## 📄 License

MIT
