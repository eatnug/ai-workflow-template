---
description: Create specification document for new feature
---

# /spec - Create Feature Specification

Create specification for a new feature by analyzing current state, understanding user intent, performing gap analysis, and asking clarifying questions.

**Usage**: `/spec <feature-description>`

**Example**: `/spec Add user authentication feature`

---

## Goal

Create a specification document that captures requirements, analyzes impact, and defines success criteria.

## What You Should Do

### 1. Analyze Context (Systems Thinking)
- Read relevant documentation and architecture overview
- Research existing codebase to understand current state
- Identify what's missing (gap analysis)

**Think**: What's the broader context? How does this fit? What could go wrong?

### 2. Question & Clarify (User in the Loop)
**CRITICAL**: ALWAYS use the native AskUserQuestion tool (or equivalent for your CLI) when you encounter:
- Vague requirements ("make it better" → What specifically?)
- Multiple valid approaches (REST API vs GraphQL?)
- Business decisions (pricing, access control, workflows)
- Unclear scope (MVP vs full feature?)

**DO NOT** ask questions via plain text responses. Use the question tool to ensure proper user interaction.

### 3. Validate Against Rules (Skills)
Before writing the spec, ensure:
- You understand the project architecture
- You can identify which areas/modules are affected
- The feature aligns with existing patterns

If available, use skills to validate architectural alignment and conventions.

### 4. Present Analysis (Approval Gate)
Show the user your analysis:
- Current state summary
- Gap analysis (what's missing)
- Identified questions/ambiguities
- Proposed approach

**Wait for confirmation before writing the spec.**

### 5. Write Specification (Execute)
Only after user approval:
- Use template: ../templates/specs/spec-template.md
- Include all gathered context
- Document decisions made
- Define clear success criteria
- Save to: docs/specs/{slug}.md

**Slug format**: `YYYY-MM-DD-{feature-name}`

If UI feature:
- Create separate UI requirements doc
- Save to: docs/specs/ui-requirements/{slug}-ui.md
- Ask if user wants to provide Figma designs

### 6. Update Knowledge Base (Optional)
If this spec reveals new patterns or decisions:
- Consider updating project documentation
- Document architectural decisions
- Build on cumulative knowledge

## What NOT to Do

- ❌ Don't assume requirements
- ❌ Don't create specs without user approval
- ❌ Don't skip asking questions when uncertain
- ❌ Don't violate architecture rules
- ❌ Don't proceed if analysis shows red flags

## Project Configuration

Project structure:

```javascript
const projectConfig = {
  // Phase context
  phase: "1",  // Spec = Phase 1 (business understanding only)

  // Paths
  paths: {
    templates: {
      spec: "../templates/specs/spec-template.md",
      uiRequirements: "../templates/specs/ui-requirements-template.md"
    },
    output: {
      specs: "docs/specs/",
      uiRequirements: "docs/specs/ui-requirements/"
    }
  },

  // Slug format
  slugFormat: "YYYY-MM-DD-{feature-name}"
}
```

## Output

**Success**:
```
╔══════════════════════════════════════════════╗
║ Specification Created                        ║
╚══════════════════════════════════════════════╝

📄 Spec: docs/specs/{slug}.md
📄 UI Requirements: docs/specs/ui-requirements/{slug}-ui.md (if UI)

📊 Analysis:
- Gaps identified: X (Y critical)
- Clarification questions: Z
- Requirements defined: N

✅ Next Steps:
1. Review spec
2. Run: /plan {slug}
```

---

**Note**: This command is project-specific. How you achieve the goal is up to you - you can handle it directly or delegate to an agent. The key is to think, question, validate, propose, and execute thoughtfully.
