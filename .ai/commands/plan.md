---
description: Create implementation plan from specification (ThirdCommit project)
---

# /plan - Create Implementation Plan

Create technical implementation plan with task breakdown, use cases for TDD, and test generation.

**Usage**: `/plan <slug>`

**Example**: `/plan PK-2025-10-29-bookmark-folders`

---

## Goal

Create a technical implementation plan from specification, breaking it down into focused tasks with TDD preparation (for backend).

## What You Should Do

### 1. Analyze Scope (Systems Thinking)
- Load spec: docs/specs/{slug}.md
- Research codebase for existing patterns
- Analyze complexity and size (TINY/SMALL/MEDIUM/LARGE)
- Identify technical challenges

**Think**: How complex is this? What patterns exist? What's the best approach?

**If TINY** (1-3 files, < 5min): Suggest using /quick workflow instead of full planning.

### 2. Question Technical Decisions (User in the Loop)
**IMPORTANT**: Ask the user about:
- Architecture patterns to use (which pattern fits best?)
- Library/framework choices (existing vs new?)
- Data structure designs (how to model this?)
- API design decisions (REST shape, GraphQL schema?)
- Testing strategies (unit vs integration focus?)

Use AskUserQuestion when multiple valid approaches exist.

### 3. Validate Architecture (Skills)
Before creating plan, ensure:
- You understand FE/BE architecture rules completely
- You know layer boundaries and MUST/MUST NOT rules
- You've identified which layers will be affected
- The approach complies with architecture

Use skills:
- `architecture-guard` - Validate layer placement
- `codebase-conventions` - Find existing patterns
- `docs-conventions` - Load Phase 1+2 context

### 4. Present Technical Design (Approval Gate)
Show the user:
- Scope analysis (size, complexity, time estimate)
- Proposed technical approach
- Task breakdown summary (how many tasks, dependencies)
- Architecture compliance assessment

**Wait for confirmation before creating plan.**

### 5. Create Implementation Plan (Execute)
Only after user approval:

**Split into micro-tasks**:
- One task = 1-3 files
- Each task < 1 hour
- Clear dependencies

**For backend tasks**:
- Define use cases (Given/When/Then scenarios)
- Generate failing tests (RED state for TDD)
- Write test files BEFORE implementation

**Create plan directory**: `docs/plans/{slug}/`
- `main.md` - Overview, technical design, task list table
- `task-1.md` - First task details
- `task-2.md` - Second task details
- ... (one file per task)

Use templates:
- `docs/plans/.template/main-template.md`
- `docs/plans/.template/task-template.md`

### 6. Update Knowledge Base (Optional)
If plan reveals new patterns or technical decisions:
- Update docs/kb/{SERVICE}_TECHNICAL.md
- Document why certain approaches were chosen
- Build on cumulative knowledge

## What NOT to Do

- ❌ Don't assume technical decisions
- ❌ Don't skip architecture validation
- ❌ Don't create plans for TINY tasks (suggest /quick)
- ❌ Don't violate layer boundaries
- ❌ Don't proceed without user confirmation

## Project Configuration

ThirdCommit project structure:

```javascript
const projectConfig = {
  // Phase context
  phase: "2",  // Plan = Phase 1+2 (business + task context)

  // Paths
  paths: {
    rules: {
      overview: "docs/rules/OVERVIEW.md",
      architecture: {
        frontend: "docs/rules/FE_CLEAN_ARCHITECTURE.md",
        backend: "docs/rules/BE_CLEAN_ARCHITECTURE.md"
      }
    },
    kb: {
      business: "docs/kb/{SERVICE}_BUSINESS.md",
      technical: "docs/kb/{SERVICE}_TECHNICAL.md"
    },
    specs: "docs/specs/",
    templates: {
      mainPlan: "docs/plans/.template/main-template.md",
      taskPlan: "docs/plans/.template/task-template.md"
    },
    output: {
      plans: "docs/plans/"  // Creates: docs/plans/{slug}/main.md + task-*.md
    }
  },

  // Codebase mapping
  codebaseMap: {
    source: {
      backend: "api/src/",
      frontends: ["picko-app/src/", "picko-web/src/", "palace-web/src/", "melon-musk/src/", "blog/src/"]
    },
    conventions: {
      services: "**/application/services/**/*Service.ts",
      repositories: "**/adapters/outbound/repositories/**/*Repository.ts",
      controllers: "**/adapters/inbound/controllers/**/*Controller.ts",
      hooks: "**/adapters/inbound/hooks/use*.{ts,tsx}",
      components: "**/presentation/components/**/*.tsx",
      pages: "**/presentation/pages/**/*.tsx"
    }
  },

  // Service mapping
  serviceMapping: {
    "PK": ["picko-app", "picko-web"],
    "MM": ["melon-musk"],
    "PLC": ["palace-web"],
    "BLOG": ["blog"]
  }
}
```

## Output

**Success**:
```
╔══════════════════════════════════════════════╗
║ Implementation Plan Created                  ║
╚══════════════════════════════════════════════╝

📄 Plan Directory: docs/plans/{slug}/
   - main.md (overview + task list)
   - task-1.md, task-2.md, ... (individual tasks)

📊 Scope:
- Size: MEDIUM
- Total Tasks: X
- Backend: Y tasks (with TDD)
- Frontend: Z tasks (manual testing)

🧪 Tests Generated (Backend):
- Test files: N
- Currently FAILING (RED state) - ready for TDD

✅ Next Steps:
1. Review plan: docs/plans/{slug}/main.md
2. Review individual tasks: docs/plans/{slug}/task-*.md
3. Verify tests failing: pnpm run test
4. Run: /implement {slug}
```

---

**Note**: This command is PROJECT-SPECIFIC for ThirdCommit. How you achieve the goal is up to you - you can handle it directly or delegate to an agent. The key is to think, question, validate, propose, and execute thoughtfully.

**TDD Note**: For backend tasks, generate failing tests during planning phase. This is expected (RED state). Implementation will make them pass (GREEN state).
