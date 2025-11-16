# Task N: [Task Name]

**Plan**: docs/plans/[slug]/main.md
**Task ID**: task-N
**Type**: backend | frontend
**Layer**: data | application | infrastructure | api | presentation
**Platform**: (if frontend) mobile | web
**Estimated Time**: Xmin | Xh

---

## Goal

Clear, concise description of what this task achieves (1-2 sentences).

---

## Context

**Dependencies**: List of task IDs this task depends on (e.g., task-1, task-2)
**Related Files**: Files from previous tasks that are relevant

**What's Done Before This Task**:
- List what has been implemented in prior tasks
- Explain the current state

**What This Task Adds**:
- What new functionality this task introduces
- How it builds on previous work

---

## Files to Modify/Create

List exact file paths:
- `path/to/file1.ts` - What will be done in this file
- `path/to/file2.tsx` - What will be done in this file

**Total Files**: N (keep to 1-3 files per task)

---

## Implementation Steps

### Step 1: [Action]

What to do in this step.

```typescript
// Pseudo code example (if needed for clarity)
interface Example {
  field: string
}
```

### Step 2: [Action]

What to do in this step.

### Step 3: [Action]

What to do in this step.

---

## Testing

### For Backend Tasks (TDD)

**Tests to Write/Update**:
- Test file: `path/to/test-file.spec.ts`
- Test cases:
  - Test case 1: Description
  - Test case 2: Description

**TDD Cycle**:
1. **RED**: Verify test fails (from /plan phase)
2. **GREEN**: Write minimal code to pass
3. **REFACTOR**: Improve code quality

### For Frontend Tasks (Manual)

**Manual Test Checklist**:
- [ ] Test scenario 1
- [ ] Test scenario 2
- [ ] Test scenario 3

---

## Validation

**After completing this task, verify**:
- [ ] Type check passes: `pnpm run type-check`
- [ ] Tests pass: `pnpm run test`
- [ ] Build succeeds: `pnpm run build`
- [ ] Architecture compliance (layer boundaries respected)

---

## Success Criteria

- [ ] All files created/modified as listed
- [ ] All tests passing
- [ ] No type errors
- [ ] Code follows existing patterns in codebase
- [ ] Ready to proceed to next task
