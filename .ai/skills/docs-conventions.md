---
name: docs-conventions
description: Guides documentation reading and context extraction. Enforces snapshot principle for KB docs - no phasing language, only current state. Activates when reading specs, plans, or KB docs.
---

# Documentation Conventions Skill

**Purpose**: Guide agents to read and write docs following project conventions

**When activated**: Agent reads or writes documentation

---

## KB Structure Knowledge

### Phase 1: Business Understanding

**Load ONLY**:
- `docs/rules/OVERVIEW.md` - Repository structure, all services
- `docs/kb/{SERVICE}_BUSINESS.md` - Business logic for relevant service(s)

**DO NOT load**:
- Technical architecture docs (Phase 3)
- Implementation plans
- API docs

**Use case**: Spec phase - understand business problem

---

### Phase 2: Task Context

**Load Phase 1 + Phase 2**:
- `docs/rules/OVERVIEW.md`
- `docs/kb/{SERVICE}_BUSINESS.md`
- `docs/specs/{slug}.md` - Requirements
- `docs/plans/{slug}.md` - Technical design (if reading plans)

**Optionally scan** (don't deep-read):
- `docs/rules/FE_CLEAN_ARCHITECTURE.md`
- `docs/rules/BE_CLEAN_ARCHITECTURE.md`

**Use case**: Plan phase - design technical solution

---

### Phase 3: Technical Architecture (FULL CONTEXT)

**Load Phase 1 + 2 + 3**:
- `docs/rules/OVERVIEW.md`
- `docs/kb/{SERVICE}_BUSINESS.md`
- `docs/specs/{slug}.md`
- `docs/plans/{slug}.md`
- `docs/rules/FE_CLEAN_ARCHITECTURE.md` (if frontend work)
- `docs/rules/BE_CLEAN_ARCHITECTURE.md` (if backend work)
- `docs/kb/{SERVICE}_TECHNICAL.md` (if exists)

**Use case**: Implement phase - write code following architecture

---

## Reading Strategy

### Before Writing Spec

1. Read `OVERVIEW.md` for repository context
2. Read relevant `{SERVICE}_BUSINESS.md`
3. Grep for existing similar features
4. Check existing specs for conflicts

### Before Writing Plan

1. Read the spec completely
2. Scan architecture docs (brief, understand rules)
3. Grep for existing implementations
4. Note patterns to follow

### Before Implementing

1. Read spec + plan completely
2. Read **full** architecture docs (FE/BE)
3. Read relevant technical docs
4. Understand MUST/MUST NOT rules
5. Search for existing utilities

---

## Snapshot Principle (CRITICAL)

### KB Documents = Current State ONLY

**Files affected**:
- `docs/rules/OVERVIEW.md`
- `docs/rules/FE_CLEAN_ARCHITECTURE.md`
- `docs/rules/BE_CLEAN_ARCHITECTURE.md`
- `docs/rules/API.md`
- `docs/rules/INFRASTRUCTURE.md`
- `docs/kb/{SERVICE}_BUSINESS.md`
- `docs/kb/{SERVICE}_TECHNICAL.md`

### ❌ FORBIDDEN in KB Docs

**Phasing language**:
- "Phase 1", "Phase 2", "Phase 3"
- "Next steps", "Future work", "Roadmap"
- "We will implement X", "To be done", "Coming soon"
- "Later we'll add Y"

**Chronological references**:
- "This was X, now it's Y"
- "Previously", "Originally", "Before"
- "Updated from", "Changed to", "Migrated to"
- "Used to be X"

**Temporal language**:
- "Currently", "For now", "Temporarily"
- "Eventually", "Ultimately"

### ✅ REQUIRED in KB Docs

**Present tense, factual**:
- "The system does X"
- "Users can Y"
- "Feature Z works like this"

**Write as single source of truth**:
- No reference to past or future
- Describe only what exists now
- If something doesn't exist, don't mention it

**Examples**:

❌ **Bad**:
```markdown
## Authentication

Phase 1: We implemented basic email/password auth
Phase 2: We added OAuth support
Next: We'll add 2FA

The auth system originally used JWT, but we migrated to sessions.
```

✅ **Good**:
```markdown
## Authentication

Users authenticate via email/password or OAuth providers (Google, GitHub).

**Session Management**:
- Session-based authentication
- 7-day session lifetime
- Secure, httpOnly cookies

**Supported Providers**:
- Email/password (bcrypt hashed)
- Google OAuth
- GitHub OAuth
```

---

## Event-Sourced Documents (Different Rules)

**Files**:
- `docs/specs/{slug}.md`
- `docs/plans/{slug}.md`
- `docs/changes/{slug}/`

**These ARE events** - chronological context is OK:
- They capture a moment in time
- They don't get updated (except typo fixes)
- History lives here + in git

---

## Context Extraction

### Extract ONLY What's Needed

**Spec phase**:
- Extract: What + Why (business value)
- Ignore: How (implementation details)

**Plan phase**:
- Extract: How + What files (technical design)
- Ignore: Actual code (that's for implement)

**Implement phase**:
- Extract: Rules + Patterns (architecture + conventions)
- Ignore: Examples (unless clarifying)

---

## Conflict Detection

When reading existing docs, check for:

1. **Duplicate feature names**
   - Is "bookmark folders" already in a spec?

2. **Overlapping business logic**
   - Does this conflict with existing feature?

3. **Conflicting architecture rules**
   - Do FE and BE docs contradict each other?

4. **Outdated information**
   - Does KB doc claim feature X exists, but code doesn't have it?
   - Flag for sync-keeper skill

---

## Template Compliance

### Spec Template

Location: `docs/specs/.template/spec-template.md`

**Sections to fill**:
- Title, Service, Date
- Requirements (bullet points)
- Success criteria
- Impact analysis
- UI requirements (if applicable)
- Risks

**Keep concise**: Bullets > paragraphs

### Plan Template

Location: `docs/plans/.template/plan-template.md`

**Sections to fill**:
- Title, Slug, Date
- Technical design (brief!)
- Task breakdown
- Execution strategy
- Files to modify/create
- Use cases (if TDD)
- Test files (if TDD)

**Keep concise**: Bullets > paragraphs

### Changes Template

Location: `docs/changes/.template/changes-template.md`

**Sections to fill**:
- Summary of changes
- Files changed
- Tests added
- Validation results

**Auto-generated** from git diff

---

## Loading Order

**Always load in this order**:

1. **Project structure** (OVERVIEW.md)
2. **Business context** ({SERVICE}_BUSINESS.md)
3. **Task context** (spec.md, plan.md if exist)
4. **Architecture rules** (FE/BE_CLEAN_ARCHITECTURE.md if Phase 3)
5. **Technical details** ({SERVICE}_TECHNICAL.md if Phase 3)

**Why this order?**
- Understand project before diving into specifics
- Business before technical
- General before specific
- Rules before implementation

---

## Integration with Other Skills

- Feeds **convention-enforcer**: Provides structure for validation
- Works with **sync-keeper**: Identifies outdated KB docs
- Guides **code-writer**: Provides architecture context

---

**Remember**:
- Snapshot docs = current state only
- Event docs = historical records
- Load context appropriate to phase
- Concise > verbose
