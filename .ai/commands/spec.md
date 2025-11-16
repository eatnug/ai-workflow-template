---
description: Create specification document for new feature (ThirdCommit project)
---

# /spec - Create Feature Specification

Create specification for a new feature by analyzing current state, understanding user intent, performing gap analysis, and asking clarifying questions.

**Usage**: `/spec <feature-description>`

**Example**: `/spec Add bookmark folders feature to Picko`

---

## Goal

Create a specification document that captures requirements, analyzes impact, and defines success criteria.

## What You Should Do

### 1. Analyze Context (Systems Thinking)
- Read relevant KB docs (docs/kb/{SERVICE}_BUSINESS.md)
- Read architecture overview (docs/rules/OVERVIEW.md)
- Research existing codebase to understand current state
- Identify what's missing (gap analysis)

**Think**: What's the broader context? How does this fit? What could go wrong?

### 2. Question & Clarify (User in the Loop)
**IMPORTANT**: Ask the user questions when you encounter:
- Vague requirements ("make it better" → What specifically?)
- Multiple valid approaches (REST API vs GraphQL?)
- Business decisions (pricing, access control, workflows)
- Unclear scope (MVP vs full feature?)

Use AskUserQuestion tool to clarify before proceeding.

### 3. Validate Against Rules (Skills)
Before writing the spec, ensure:
- You understand the architecture (read docs/rules/FE_CLEAN_ARCHITECTURE.md or BE_CLEAN_ARCHITECTURE.md)
- You know the service boundaries
- You can identify which layers are affected
- The feature aligns with existing patterns

Use skills:
- `docs-conventions` - Load appropriate docs for Phase 1
- `codebase-conventions` - Search patterns efficiently
- `architecture-guard` - Validate alignment

### 4. Present Analysis (Approval Gate)
Show the user your analysis:
- Current state summary
- Gap analysis (what's missing)
- Identified questions/ambiguities
- Proposed approach

**Wait for confirmation before writing the spec.**

### 5. Write Specification (Execute)
Only after user approval:
- Use template: docs/specs/.template/spec-template.md
- Include all gathered context
- Document decisions made
- Define clear success criteria
- Save to: docs/specs/{slug}.md

**Slug format**: `{SERVICE}-YYYY-MM-DD-{feature-name}`

If UI feature:
- Create separate UI requirements doc
- Save to: docs/specs/ui-requirements/{slug}-ui.md
- Ask if user wants to provide Figma designs

### 6. Update Knowledge Base (Optional)
If this spec reveals new patterns or decisions:
- Consider updating docs/kb/{SERVICE}_BUSINESS.md
- Document architectural decisions
- Build on cumulative knowledge

## What NOT to Do

- ❌ Don't assume requirements
- ❌ Don't create specs without user approval
- ❌ Don't skip asking questions when uncertain
- ❌ Don't violate architecture rules
- ❌ Don't proceed if analysis shows red flags

## Project Configuration

ThirdCommit project structure:

```javascript
const projectConfig = {
  // Phase context
  phase: "1",  // Spec = Phase 1 (business understanding only)

  // Paths
  paths: {
    rules: {
      overview: "docs/rules/OVERVIEW.md"
    },
    kb: {
      business: "docs/kb/{SERVICE}_BUSINESS.md"  // {SERVICE} = PK, MM, PLC, BLOG
    },
    templates: {
      spec: "docs/specs/.template/spec-template.md",
      uiRequirements: "docs/specs/ui-requirements/.template/ui-requirements-template.md"
    },
    output: {
      specs: "docs/specs/",
      uiRequirements: "docs/specs/ui-requirements/"
    }
  },

  // Service mapping
  serviceMapping: {
    "PK": ["picko-app", "picko-web"],
    "MM": ["melon-musk"],
    "PLC": ["palace-web"],
    "BLOG": ["blog"]
  },

  // Slug format
  slugFormat: "{SERVICE}-YYYY-MM-DD-{feature-name}"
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

**Note**: This command is PROJECT-SPECIFIC for ThirdCommit. How you achieve the goal is up to you - you can handle it directly or delegate to an agent. The key is to think, question, validate, propose, and execute thoughtfully.
