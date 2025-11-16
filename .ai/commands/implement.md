---
description: Execute implementation with TDD, auto-validation, and revision loop
---

# /implement - Execute Implementation

Implement feature task-by-task with TDD (backend), auto-validation, and revision loop until user approves.

**Usage**: `/implement <slug> [task-id] [--all]`

**Examples**:
- `/implement 2025-11-14-user-authentication` - Interactive mode (asks which task)
- `/implement 2025-11-14-user-authentication task-3` - Work on specific task
- `/implement 2025-11-14-user-authentication --all` - Run all pending tasks sequentially

---

## Goal

Implement feature based on plan, task-by-task with context isolation, auto-validation, and user review loop.

## What You Should Do

### 1. Load Plan & Determine Tasks (Context Management)
- Load plan directory: docs/plans/{slug}/
- Read `main.md` to get task list
- Determine which task(s) to work on:
  - **Interactive**: Ask user which task
  - **Specific**: `/implement {slug} task-N`
  - **All**: `/implement {slug} --all`

### 2. For Each Task: Implement with Focus

**CRITICAL**: Load ONLY the current task. Do NOT load other tasks.

#### 2a. Load ONLY Current Task (Context Isolation)
- Load `task-N.md` ONLY
- Don't load other task files
- Research patterns for THIS task only
- Keep focus laser-sharp

**Context comparison**:
- ❌ Old: Load all tasks (~38K tokens) → diluted focus
- ✅ New: Load one task (~4K tokens) → laser focus

#### 2b. Ask Implementation Questions (User in the Loop)
**CRITICAL**: ALWAYS use the native AskUserQuestion tool (or equivalent for your CLI) when you encounter during THIS task:
- Component structure decisions (how to organize?)
- Optimization strategy choices (performance vs simplicity?)
- Error handling approaches (throw vs return?)
- Edge case handling (what should happen when...?)

**DO NOT** ask questions via plain text responses. Use the question tool to ensure proper user interaction.

#### 2c. Implement with TDD (Backend) or Manual Testing (Frontend)

**Backend Tasks**:
1. **RED**: Verify tests failing (from plan phase)
   - Run test file for this task
   - Expect failures (tests exist, code doesn't)

2. **GREEN**: Write minimal code to pass tests
   - Write code incrementally
   - Run tests after each change
   - Stop when all tests pass

3. **REFACTOR**: Improve code quality
   - Clean up structure, naming, patterns
   - Run tests after each refactor
   - Ensure tests still passing

**Frontend Tasks**:
- Write code following existing patterns
- Manual testing (no TDD)
- Follow component hierarchy

**Use skills during implementation** (if available):
- Validate architectural compliance before writing
- Follow existing patterns
- Check naming and structural conventions

#### 2d. Auto-Validate (Continuous)
After implementation, automatically run project-specific validation commands:
- Type checking - No type errors
- Tests - All tests passing
- Build - Build succeeds
- Architecture compliance check

**Fix any issues before proceeding.**

#### 2e. Mark Complete & Unload
- Mark task complete
- Unload task context (automatic in next iteration)

**Repeat for next task** (if interactive or --all mode).

### 3. Deliver for Review (Approval Gate)
After all selected tasks complete:
- Generate summary of changes (what files changed, what was added)
- Show validation results (tests, build, architecture)
- Present to user

**Wait for user feedback.**

### 4. Revision Loop (User Feedback)
If user provides feedback:
- Understand what needs to change
- Identify which files/components affected
- Make targeted changes
- Re-validate automatically (tests, build, architecture)
- Present changes again

**Repeat until user approves** ("looks good", "LGTM", "approve").

### 5. Finalize (Auto on Approval)
When user approves:
- Run full validation suite
- Document changes: docs/changes/{slug}/
  - `changes.md` - Summary of what changed
  - `spec.md` - Copy of spec
  - `plan.md` - Copy of plan (main.md)
- Update project documentation if needed

## What NOT to Do

- ❌ Don't load all tasks at once (context dilution)
- ❌ Don't skip validation
- ❌ Don't finalize without user approval
- ❌ Don't violate architecture rules
- ❌ Don't mix tasks (one at a time)
- ❌ Don't skip TDD cycle for backend tasks

## Project Configuration

Project structure:

```javascript
const projectConfig = {
  // Phase context
  phase: "3",  // Implement = Full context (Phase 1+2+3)

  // Paths
  paths: {
    specs: "docs/specs/",
    plans: "docs/plans/{slug}/",  // Multi-file plan structure
    output: {
      changes: "docs/changes/"
    }
  },

  // Execution strategy
  executionStrategy: "sequential"  // Tasks run in order with immediate integration
}
```

## Output

**Interactive Mode** (Task Selection):
```
╔══════════════════════════════════════════════╗
║ /implement {slug}                            ║
╚══════════════════════════════════════════════╝

📋 Plan loaded: docs/plans/{slug}/main.md
📊 Total tasks: X
✅ Completed: Y
⏸️  Pending: Z

Which task would you like to work on?

[ ] task-1: Create entity (backend | 15min)
[ ] task-2: Add migration (backend | 10min)
...
```

**Task Implementation**:
```
╔══════════════════════════════════════════════╗
║ Working on: task-1 - Create entity           ║
╚══════════════════════════════════════════════╝

📄 Loading task plan: docs/plans/{slug}/task-1.md
🔍 Researching patterns for this task...
⚙️  Implementing...

Files changed:
- api/src/domain/entities/Entity.ts (created)

🔍 Validating task-1...
✅ Type check: passed
✅ Tests: passed (2/2)
✅ Build: success
✅ Architecture: compliant

✅ task-1 completed and validated!

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Task task-1 complete! Continue to next task?

[ ] Yes - Continue to task-2
[x] No - Stop here and review
```

**Final Approval**:
```
╔══════════════════════════════════════════════╗
║ Implementation Complete - Ready for Review   ║
╚══════════════════════════════════════════════╝

📊 Summary:
- Files changed: X
- Tests: Y/Y passing (Z% coverage)
- Build: ✅ Success
- Architecture: ✅ No violations

📝 Changes:
- Added: A, B, C
- Updated: D, E
- Tests: F new tests

🔍 Validation:
✅ All tests passing
✅ Architecture compliant
✅ Code ↔ Plan in sync
✅ Build successful

Please review and provide feedback.

[After user approves: "looks good"]

✅ Implementation approved and finalized!
📄 Changes documented: docs/changes/{slug}/
```

---

**Note**: This command is project-specific. How you achieve the goal is up to you - you can handle it directly or delegate to an agent. The key is to:
1. Load ONE task at a time (context isolation)
2. Think and question during implementation
3. Validate continuously
4. Get user approval before finalizing

**TDD Note**: Backend tasks follow RED → GREEN → REFACTOR cycle. Tests should already exist (failing) from plan phase.
