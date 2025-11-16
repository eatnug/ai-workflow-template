# Changes: [Feature Name]

**Date**: YYYY-MM-DD
**Type**: feature | fix | refactor | perf | docs
**Services**: [SERVICE_ID] (e.g., PK, MM, PL, or PK+MM for cross-service)
**Scope**: picko-app | picko-web | melon-musk | palace-web | api
**Related**: docs/specs/[slug].md

> **Writing Style**: Be concise. Only essential changes. Use bullet points. Avoid verbosity.

---

## Added

### New Patterns

- Pattern 1: Description
- Pattern 2: Description

### New Code

- Module: `src/features/[name]/`
  - `File1`: Description
  - `File2`: Description

- API Endpoints:
  - `POST /api/[endpoint]` - Description
  - `GET /api/[endpoint]` - Description

### New Dependencies

- `package@version` - Why we added it

---

## Modified

### Updated Patterns

- Pattern 1: How it changed
- Pattern 2: How it changed

### Changed Code

- `src/path/to/file.ts`
  - Changed: Description
  - Added: Description
  - Removed: Description

### Database Schema

```prisma
model Example {
  // Changes
}
```

---

## Deprecated/Removed

- ❌ Old thing (why removed)
- ⚠️  Deprecated: Old API (migration path)

---

## Why (Rationale)

### Design Decisions

- **Decision 1**: Why we made this choice
  - Trade-off: What we gave up
  - Acceptable because: Why it's okay

### Performance Considerations

- Consideration 1
- Consideration 2

---

## Impact

### Breaking Changes

- ⚠️  Breaking change 1 (migration needed)

### Affected Components

- Frontend: List
- Backend: List
- Database: List

### New Capabilities

- Capability 1
- Capability 2

---

## Testing Notes

### New Tests

- Unit: Description (X tests)
- Integration: Description (Y tests)
- E2E: Flows tested

### Edge Cases Covered

- Edge case 1
- Edge case 2

---

## Related Issues

- Resolves: #123
- Related: #456

---

## Next Steps

- [ ] Future improvement 1
- [ ] Future improvement 2
