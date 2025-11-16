# Plan: [Feature Name]

**Date**: YYYY-MM-DD
**Spec**: docs/specs/[slug].md
**Status**: Draft | Approved | In Progress | Completed
**Services**: [SERVICE_ID] (e.g., PK, MM, PLC, or PK+MM for cross-service)

> **Writing Style**: Be concise. Only essential information. Use bullet points, tables. Avoid verbosity.

---

## Overview

Brief summary (2-3 sentences) of the plan and what will be implemented.

---

## Technical Design

### Architecture

High-level architecture changes and patterns to be used.

### Data Model

Database schema changes, new entities, relationships.

### API Design

New endpoints, changes to existing endpoints, API contracts.

### UI Components

(If UI feature) Component hierarchy, state management approach.

---

## Task List

**Total Tasks**: N
**Execution Strategy**: Sequential | Sequential-then-Parallel | Parallel

| Task ID | Task Name | Type | Estimated Time | Dependencies |
|---------|-----------|------|----------------|--------------|
| task-1  | [Name]    | backend | 30min | - |
| task-2  | [Name]    | backend | 45min | task-1 |
| task-3  | [Name]    | frontend | 1h | task-2 |
| ...     | ...       | ... | ... | ... |

**Backend Tasks**: N (with TDD)
**Frontend Tasks**: N (manual testing)

---

## Execution Strategy

**Strategy**: Sequential | Sequential-then-Parallel

### Sequential
Tasks will be implemented in order: task-1 → task-2 → task-3 → ...

### Sequential-then-Parallel (if applicable)
- **Backend** (Sequential): task-1 → task-2 → ... → task-N
- **Frontend** (Parallel): After backend complete, mobile and web can run in parallel

### Validation Checklist (Per Task)
- [ ] Type check passes
- [ ] Tests pass (unit + integration)
- [ ] Build succeeds
- [ ] Architecture compliance verified

---

## Testing Strategy

- **Unit Tests**: What components/services to test
- **Integration Tests**: What workflows to test
- **E2E Tests**: What user flows to test

---

## Rollout Plan

How to deploy/release:
1. Step 1
2. Step 2
3. Step 3
