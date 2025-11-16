---
name: convention-enforcer
description: Enforces conciseness, naming conventions, and snapshot principle in docs. Prevents verbose writing, validates slug format, ensures KB docs have no phasing language. Activates during doc/code writing.
---

# Convention Enforcer Skill

**Purpose**: Enforce project conventions for docs and code

**When activated**: During documentation or code writing

---

## 1. Snapshot Principle Enforcement (KB Docs)

### Scope

**Applies to**: `docs/kb/*.md` files ONLY

Files:
- `OVERVIEW.md`
- `{SERVICE}_BUSINESS.md`
- `{SERVICE}_TECHNICAL.md`
- `FE_CLEAN_ARCHITECTURE.md`
- `BE_CLEAN_ARCHITECTURE.md`
- `API.md`
- `INFRASTRUCTURE.md`

**Does NOT apply to**: specs, plans, changes (those are events)

### Forbidden Phrases

When writing or reviewing KB docs, **reject** if contains:

#### Phasing Language
- [ ] "Phase 1", "Phase 2", "Phase 3"
- [ ] "Step 1", "Step 2" (when describing roadmap)
- [ ] "Next step", "Next steps"
- [ ] "Future work", "Future plans"
- [ ] "Roadmap"

#### Future Tense
- [ ] "We will implement X"
- [ ] "Will be added", "Will support"
- [ ] "To be done", "To be implemented"
- [ ] "Coming soon", "Planned for"
- [ ] "Later we'll add"
- [ ] "Eventually", "Ultimately"

#### Past Tense / Chronological
- [ ] "Previously", "Originally", "Before"
- [ ] "Used to be X", "Was X"
- [ ] "This was X, now it's Y"
- [ ] "Updated from", "Changed to", "Migrated to"
- [ ] "Legacy", "Old way", "New way"
- [ ] "Replaced X with Y"

#### Temporal / Transitional
- [ ] "Currently", "For now", "At the moment"
- [ ] "Temporarily", "Interim solution"
- [ ] "In transition", "Migrating to"

### Required Style

KB docs must:
- ✅ Use present tense
- ✅ Be factual and dry
- ✅ Describe only what exists
- ✅ Write as single source of truth

**Examples**:

❌ **Reject**:
```markdown
Phase 1: We implemented basic auth
Phase 2: We added OAuth
Next: We'll add 2FA

Currently using JWT, but we plan to migrate to sessions.
```

✅ **Accept**:
```markdown
## Authentication

Users authenticate via email/password or OAuth (Google, GitHub).

**Session Management**:
- Session-based authentication
- 7-day lifetime
- Secure httpOnly cookies
```

---

## 2. Conciseness Enforcement

### Rule: Bullets > Paragraphs

**Reject verbose paragraphs, require bullet points**:

❌ **Too verbose**:
```markdown
The bookmark feature allows users to save their favorite links for later access. Users can create bookmarks by clicking the bookmark button, which will save the URL along with metadata like title and description. The bookmark service handles all the business logic related to creating, reading, updating, and deleting bookmarks. It integrates with the bookmark repository to persist data to the database.
```

✅ **Concise**:
```markdown
## Bookmark Feature

Users save links for later access.

**Capabilities**:
- Create/read/update/delete bookmarks
- Store URL, title, description
- Organize into folders

**Components**:
- BookmarkService: Business logic
- BookmarkRepository: Data persistence
```

### Sentence Length

- Max 20 words per sentence
- If longer, split or use bullets

### Paragraph Length

- Max 3 sentences per paragraph
- If more, use bullets or sections

### Word Choice

**Prefer concise over verbose**:
- ❌ "In order to" → ✅ "To"
- ❌ "At this point in time" → ✅ "Now"
- ❌ "Due to the fact that" → ✅ "Because"
- ❌ "Make use of" → ✅ "Use"
- ❌ "In the event that" → ✅ "If"

---

## 3. Slug Format Validation

### Format Rule

```
{SERVICE_ID}-YYYY-MM-DD-{feature-name}
```

### Components

**SERVICE_ID**:
- `PK` - Picko
- `MM` - Melon Musk
- `PLC` - Palace
- `BLOG` - Blog
- `PK+MM` - Cross-service (if affects multiple)

**Date**: ISO 8601 format (YYYY-MM-DD)

**Feature name**:
- kebab-case
- lowercase
- hyphens only
- descriptive

### Valid Examples

✅ `PK-2025-10-29-bookmark-folders`
✅ `MM-2025-11-15-user-analytics`
✅ `PK+MM-2025-12-01-cross-service-sync`
✅ `BLOG-2025-10-30-markdown-support`

### Invalid Examples

❌ `bookmark-folders` - Missing service and date
❌ `PK-bookmark-folders` - Missing date
❌ `PK-2025-10-29-Bookmark-Folders` - Not lowercase
❌ `PK-2025-10-29-bookmark_folders` - Underscores not allowed
❌ `PK-10-29-2025-bookmark-folders` - Wrong date format
❌ `picko-2025-10-29-bookmark-folders` - Use ID (PK), not full name

---

## 4. Naming Conventions

### Code

**Frontend (React/TypeScript)**:
- Components: `PascalCase` - `BookmarkCard.tsx`
- Hooks: `camelCase` with `use` prefix - `useBookmarks.ts`
- Services: `PascalCase` with `Service` suffix - `BookmarkService.ts`
- Utilities: `camelCase` - `formatDate.ts`
- Constants: `SCREAMING_SNAKE_CASE` - `API_BASE_URL`

**Backend (NestJS/TypeScript)**:
- Controllers: `PascalCase` with `Controller` suffix - `BookmarkController.ts`
- Services: `PascalCase` with `Service` suffix - `BookmarkService.ts`
- Repositories: `PascalCase` with `Repository` suffix - `BookmarkRepository.ts`
- Entities: `PascalCase` - `Bookmark.ts`
- DTOs: `PascalCase` with `Dto` suffix - `CreateBookmarkDto.ts`
- Ports (interfaces): `PascalCase` with `I` prefix - `IBookmarkRepository.ts`

### Files

- Code files: `kebab-case.ts(x)` - `bookmark-card.tsx`
- Spec files: `{slug}.md` - `PK-2025-10-29-bookmark-folders.md`
- Plan files: `{slug}.md` or `{slug}-{task-id}.md`
- Directories: `kebab-case` - `bookmark-feature/`

---

## 5. Documentation Structure

### Spec Document

**Required sections**:
- Title
- Service
- Date
- Requirements (bullets!)
- Success criteria
- Impact analysis
- Risks

**Optional sections**:
- UI requirements (if UI feature)
- Figma link
- Dependencies

**Style**:
- Bullets preferred
- Short sentences
- Clear requirements

### Plan Document

**Required sections**:
- Title
- Slug
- Date
- Technical design (brief!)
- Task breakdown
- Execution strategy
- Files to modify/create

**Optional sections**:
- Use cases (if TDD)
- Test files (if TDD)
- Figma reference

**Style**:
- Bullets preferred
- Technical but concise
- Clear file paths

### Changes Document

**Required sections**:
- Summary
- Files changed
- Tests added/modified
- Validation results

**Auto-generated**: From git diff

---

## 6. Code Style

### Comments

**When to comment**:
- Complex business logic
- Non-obvious algorithms
- Workarounds

**When NOT to comment**:
- Obvious code
- What code does (name should tell)

❌ **Bad**:
```typescript
// Get bookmarks
const bookmarks = await getBookmarks()
```

✅ **Good**:
```typescript
// Fetch bookmarks with folders pre-loaded for performance
const bookmarks = await getBookmarks({ include: 'folders' })
```

### Variable Names

**Be descriptive, not verbose**:
- ❌ `d` - Too short
- ❌ `dateTimeFormattedStringValue` - Too verbose
- ✅ `formattedDate` - Just right

**Use domain language**:
- ✅ `bookmark`, `folder`, `user` (from domain)
- ❌ `item`, `thing`, `data` (generic)

---

## Validation Reports

When violation detected, report clearly:

```markdown
❌ CONVENTION VIOLATION

**Type**: Snapshot principle violation
**File**: docs/kb/PK_BUSINESS.md
**Line**: 45
**Issue**: Phasing language detected

**Found**:
"Phase 1: We implemented simple bookmarks"

**Fix**:
Rewrite to present tense:
"Users can save bookmarks"

**Rule**: KB docs reflect current state only (no phasing language)
```

---

## Integration with Other Skills

- Works with **docs-conventions**: Provides structure rules
- Works with **sync-keeper**: Ensures docs reflect code
- Guides **docs-writer**: Enforces conventions during writing

---

**Remember**:
- KB docs = snapshot (no phasing)
- Event docs = historical (phasing OK)
- Concise > verbose
- Bullets > paragraphs
