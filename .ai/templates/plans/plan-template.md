# Plan: [Feature Name]

> **⚠️ DEPRECATED**: This template is deprecated. Use the new multi-file approach instead:
> - `main-template.md` for plan overview
> - `task-template.md` for individual task files
>
> The new workflow generates:
> - `docs/plans/{slug}/main.md` - Overview + task list
> - `docs/plans/{slug}/task-N.md` - Individual task details
>
> This provides better context isolation and focus during implementation.

**Date**: YYYY-MM-DD
**Spec**: docs/specs/[slug].md
**Status**: Draft | Approved | In Progress | Completed
**Services**: [SERVICE_ID] (e.g., PK, MM, PL, or PK+MM for cross-service)

> **Writing Style**: Be concise. Only essential information. Use bullet points, tables. Avoid verbosity.

> **Code Documentation Standard**: DO NOT write actual implementation code in this document. Maximum detail level:
> - **Pseudo code** for logic explanation
> - **Simple interfaces** for contracts (no implementation)
> - **JSON** for data structures (when possible)
> - **Text diagrams** for architecture (folder trees, etc.)
>
> Example pseudo code (maximum detail):
> ```
> SomeService
>     SomeMethod(paramA, paramB): result {
>         validate parameters
>         fetch data from repository
>         transform according to business rules
>         return processed result
>     }
> ```

---

## Overview

Brief summary (2-3 sentences) of the plan.

---

## Technical Design

### Architecture

High-level architecture changes.

### Data Model

Database schema changes, new models, etc.

### API Design

New endpoints, changes to existing endpoints.

### UI Components

(If UI feature) Component hierarchy, state management.

---

## Task Breakdown

### Task 1: [Name]

**Scope**: What this task covers
**Files**: List of files to modify/create
**Estimated Time**: X hours

### Task 2: [Name]

...

---

## Execution Strategy

**Strategy**: Sequential | Parallel

### Sequential (Default)

Tasks will be implemented in order:
1. Task 1
2. Task 2
3. ...

### Parallel (Conditional)

**Checklist**:
- [ ] BE/FE completely separated
- [ ] API interface clearly defined
- [ ] Independent testing possible
- [ ] Mock data available
- [ ] No file conflicts expected
- [ ] Integration cost < time saved

If checklist passes:
- **Backend**: Task A, Task B
- **Frontend**: Task C, Task D
- **Interface**: API spec defined in [location]

---

## Implementation Steps

Detailed steps for each task.

---

## Testing Strategy

- Unit tests: What to test
- Integration tests: What to test
- E2E tests: What flows to test

---

## Rollout Plan

How to deploy/release:
1. Step 1
2. Step 2
