---
name: sync-keeper
description: Ensures code and docs stay synchronized. Validates KB docs reflect actual codebase state, checks examples are valid, flags outdated documentation. Activates after code changes or during validation.
---

# Sync Keeper Skill

**Purpose**: Keep code and documentation in sync

**When activated**: After code changes, during validation, or when updating KB docs

---

## What "In Sync" Means

### Code → Docs

**KB technical docs must reflect actual code**:
- If code has FolderEntity, KB should mention folders
- If code removed feature X, KB shouldn't reference it
- If architecture changed, architecture docs should reflect it

### Docs → Code

**Code must implement what docs claim**:
- If KB says "supports real-time sync", code must have it
- If API doc lists endpoint, endpoint must exist
- If architecture doc has MUST rule, code must follow it

### Examples Stay Valid

**Code examples in docs must work**:
- Imports must be correct
- Method signatures must match
- Type definitions must be current

---

## Validation Process

### 1. Identify Changed Areas

**After code changes**, determine what changed:
- New features added
- Features modified
- Features removed
- Architecture changes

**Use**:
- Git diff
- Changes document
- File analysis

### 2. Check Affected KB Docs

**For each change, identify which KB docs might be affected**:

| Change Type | Affected KB Docs |
|-------------|------------------|
| New feature | `{SERVICE}_BUSINESS.md`, `{SERVICE}_TECHNICAL.md` |
| Architecture change | `FE_CLEAN_ARCHITECTURE.md` or `BE_CLEAN_ARCHITECTURE.md` |
| API change | `API.md` |
| Infrastructure change | `INFRASTRUCTURE.md` |
| Cross-service | `OVERVIEW.md`, multiple `_BUSINESS.md` |

### 3. Compare Code vs Docs

**Read relevant sections of KB docs and check**:

#### Features Mentioned in Docs Exist in Code

❌ **Out of sync**:
```markdown
# KB doc says:
"Users can tag bookmarks"

# Code check:
Grep "tag" --glob "**/bookmark/**/*.ts" --output_mode files_with_matches
# → No results

# Violation: Docs claim feature that doesn't exist
```

✅ **In sync**:
```markdown
# KB doc says:
"Users can organize bookmarks into folders"

# Code check:
Grep "folder" --glob "**/bookmark/**/*.ts"
# → Found FolderEntity, FolderService, etc.

# Good: Feature exists
```

#### Code Features Are Documented

❌ **Out of sync**:
```bash
# Code has:
class RealTimeSyncService { ... }

# KB doc doesn't mention:
# (no reference to real-time sync anywhere)

# Violation: Undocumented feature
```

✅ **In sync**:
```bash
# Code has:
class RealTimeSyncService { ... }

# KB doc says:
"Bookmarks sync in real-time across devices via WebSocket"

# Good: Feature documented
```

#### Examples Still Work

❌ **Out of sync**:
```typescript
// KB doc example:
import { BookmarkService } from '@/services'  // Old import path

// Actual code:
// BookmarkService is now in application/services/

# Violation: Example uses outdated import
```

✅ **In sync**:
```typescript
// KB doc example:
import { BookmarkService } from '@/application/services'

// Actual code:
// Matches actual location

# Good: Example works
```

---

## Sync Checks

### Check 1: Feature Existence

**For each feature mentioned in KB docs**:

1. Extract feature name
2. Search codebase for related code
3. Verify implementation exists

```bash
# KB mentions "bookmark folders"
# Check:
Grep "Folder" --glob "**/bookmark/**/*.ts" --output_mode files_with_matches

# If found: ✅ In sync
# If not found: ❌ Out of sync
```

### Check 2: Architecture Compliance

**KB architecture docs vs actual code**:

1. Read MUST/MUST NOT rules from KB
2. Scan recent code for violations
3. Report mismatches

```bash
# KB says: "Services MUST use Ports"
# Check recent services:
Grep "class.*Service" --glob "api/src/**/services/**/*.ts" -A 10

# Verify constructor uses @Inject(PORT_SYMBOL)
# If yes: ✅ In sync
# If no: ❌ Out of sync
```

### Check 3: API Documentation

**KB API docs vs actual endpoints**:

1. Read API doc for endpoint list
2. Check controllers for actual endpoints
3. Verify signatures match

```bash
# KB lists: POST /api/bookmarks/folders
# Check:
Grep "@Post.*folder" --glob "**/controllers/**/*.ts"

# If found with matching signature: ✅ In sync
# If not found or different signature: ❌ Out of sync
```

### Check 4: Example Code

**Code examples in KB docs**:

1. Extract code examples from KB
2. Check imports/types still exist
3. Verify method signatures match

```typescript
// KB example:
const result = await bookmarkService.create({ title, url })

// Check:
// 1. Does BookmarkService exist?
// 2. Does it have create() method?
// 3. Does create() accept { title, url }?

// If all yes: ✅ In sync
// If any no: ❌ Out of sync
```

---

## Sync Reports

### When In Sync

```markdown
✅ **Sync Status: Good**

**Checked**:
- PK_BUSINESS.md vs picko-app code
- PK_TECHNICAL.md vs picko-app code
- API.md vs api code

**Results**:
- All documented features exist in code
- All code features documented
- No outdated examples found
- Architecture compliance verified
```

### When Out of Sync

```markdown
⚠️ **Sync Issues Detected**

**Issue 1: Undocumented Feature**
- **Code has**: RealTimeSyncService
- **KB docs**: No mention of real-time sync
- **File**: docs/kb/PK_TECHNICAL.md
- **Suggestion**: Add section about real-time sync

**Issue 2: Outdated Example**
- **KB example**: Uses old import path `@/services`
- **Actual path**: `@/application/services`
- **File**: docs/kb/PK_TECHNICAL.md:145
- **Fix**: Update import in example

**Issue 3: Missing Feature**
- **KB claims**: "Users can tag bookmarks"
- **Code check**: No Tag entity, service, or repository found
- **File**: docs/kb/PK_BUSINESS.md:78
- **Fix**: Remove tag reference OR implement feature
```

---

## Auto-Sync Suggestions

When KB docs need updates, suggest specific changes:

```markdown
**Suggested KB Update**

**File**: docs/kb/PK_TECHNICAL.md
**Section**: Bookmark Feature

**Add**:
```markdown
### Real-Time Sync

Bookmarks sync across devices in real-time via WebSocket.

**Implementation**:
- RealTimeSyncService: Manages sync logic
- WebSocket connection per user
- Optimistic updates on client
- Conflict resolution: last-write-wins
```

**This reflects the RealTimeSyncService added in PK-2025-10-29-bookmark-folders**
```

---

## Integration with Changes Documentation

**After implementation, check if KB update needed**:

1. Read changes document
2. Identify new/modified features
3. Check if KB mentions them
4. If not, suggest KB update

**Automatic KB update trigger**:
- New entity/service/feature added → Update BUSINESS.md
- Architecture pattern changed → Update TECHNICAL.md
- New API endpoint → Update API.md
- Infrastructure change → Update INFRASTRUCTURE.md

---

## Sync Strategy

### During Implementation

**Step 1**: Implement code
**Step 2**: Auto-validate sync (this skill activates)
**Step 3**: If out of sync detected, ask:
```
KB docs need update to reflect new code.
Update now? [yes/no]
```

### Periodic Audits

**Run full sync check**:
```bash
# Check all KB docs against code
/validate --scope=all

# This triggers comprehensive sync check
```

---

## Examples Detection

### Extract Examples from KB

Look for code blocks in KB markdown:
````markdown
```typescript
// This is an example
const bookmark = await service.create(...)
```
````

### Validate Each Example

1. **Check imports exist**:
   ```typescript
   import { BookmarkService } from '@/application/services'
   // Verify: Does @/application/services export BookmarkService?
   ```

2. **Check types/interfaces**:
   ```typescript
   interface CreateBookmarkDto { title: string; url: string }
   // Verify: Does this interface exist? Same fields?
   ```

3. **Check method signatures**:
   ```typescript
   await service.create({ title, url })
   // Verify: Does service have create()? Takes these params?
   ```

---

## Sync Scoring

Calculate sync health:

```
Sync Score = (Synced Items / Total Items) × 100%

Example:
- Features mentioned in KB: 10
- Features found in code: 9
- Examples in KB: 5
- Examples that work: 4

Synced: 9 + 4 = 13
Total: 10 + 5 = 15
Score: 13/15 = 86.7%

Threshold:
- 100%: Perfect sync
- 90-99%: Good (minor updates needed)
- 70-89%: Fair (needs attention)
- <70%: Poor (major sync issues)
```

---

## Integration with Other Skills

- Works with **docs-conventions**: Knows which KB docs exist
- Works with **codebase-conventions**: Searches code efficiently
- Feeds **convention-enforcer**: Provides current state for snapshot validation
- Triggers **docs-writer**: Suggests KB updates when needed

---

**Remember**:
- KB docs = source of truth
- Code should match what docs claim
- Examples should actually work
- Check sync after every significant change
