---
description: Phase 4: Consolidate changes into KB to update knowledge base (ThirdCommit project)
---

# /consolidate-kb Command

Consolidate event-sourced change records into snapshot KB documents. Merges changes chronologically and updates BUSINESS.md, TECHNICAL.md, and OVERVIEW.md files.

**Usage**: `/consolidate-kb [service-id] [--full]`

**Examples**:
- `/consolidate-kb` - Consolidate all new changes (incremental)
- `/consolidate-kb PK` - Consolidate only Picko changes
- `/consolidate-kb --full` - Regenerate entire KB from all changes

---

## When to Use

**Event Sourcing → Snapshot Conversion**:
- Implementation creates **change docs** (event records in docs/changes/)
- Consolidation merges into **KB docs** (current state in docs/kb/)

**Consolidate after**:
- Major feature completions
- Every 5-10 tasks
- Before releases
- Weekly/monthly maintenance

**Purpose**: Keep KB docs current without manually updating them during implementation.

---

## Project Configuration

```typescript
const projectConfig = {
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
    output: {
      changes: "docs/changes/"
    }
  },

  serviceMapping: {
    "PK": ["picko-app", "picko-web"],
    "MM": ["melon-musk"],
    "PLC": ["palace-web"],
    "BLOG": ["blog"]
  },

  consolidatedTimestampFile: ".consolidated"
}
```

## Execute

```typescript
Task({
  subagent_type: "kb-consolidator",
  description: "Consolidate changes into KB",
  prompt: `
    Consolidate event-sourced change records into KB documents.

    ${serviceId ? `Service: "${serviceId}"` : "All services"}
    ${fullRebuild ? "Mode: Full rebuild" : "Mode: Incremental (new changes only)"}

    Project Config:
    ${JSON.stringify(projectConfig, null, 2)}

    Process:
    1. Read last consolidation timestamp (.consolidated)
    2. Find all change documents since last consolidation
       (or all changes if --full rebuild)
    3. Group changes by service (PK, MM, PLC, BLOG)
    4. Extract business and technical updates from changes
    5. Update KB documents:
       - BUSINESS.md (user-facing features, business logic)
       - TECHNICAL.md (architecture, entities, components)
       - OVERVIEW.md (high-level project summary)
       - Architecture docs (if patterns changed)
    6. Resolve conflicts chronologically (later wins)
    7. Update .consolidated timestamp
    8. Generate consolidation report

    Return KBConsolidatorOutput
  `
})
```

## Workflow

```
Change Logs (Events) → KB Docs (Snapshot)

1. Read .consolidated timestamp
   └─ Last consolidation: 2025-10-20 10:00:00

2. Find new changes
   ├─ docs/changes/PK-2025-10-21-folders/CHANGES.md
   ├─ docs/changes/PK-2025-10-25-sync/CHANGES.md
   └─ docs/changes/MM-2025-10-27-export/CHANGES.md

3. Group by service
   ├─ PK: 2 changes
   └─ MM: 1 change

4. Extract updates
   ├─ Business: "Folder organization, Real-time sync"
   └─ Technical: "Folder entity, SyncService, WebSocket"

5. Update KB docs
   ├─ docs/kb/PK_BUSINESS.md (merged 2 changes)
   ├─ docs/kb/PICKO_APP_TECHNICAL.md (merged 2 changes)
   ├─ docs/kb/MM_BUSINESS.md (merged 1 change)
   └─ docs/rules/OVERVIEW.md (updated project summary)

6. Update timestamp
   └─ .consolidated: 2025-10-29 15:30:00

7. Done!
```

## Output Examples

### Incremental Consolidation (Default)

```
╔══════════════════════════════════════════════╗
║ KB Consolidation Complete                   ║
╚══════════════════════════════════════════════╝

📊 Changes Processed: 5
- Since: 2025-10-20 10:00:00
- Range: 9 days

🏢 Services Updated: 2
- PK (Picko): 3 changes
- MM (Melon Musk): 2 changes

📄 KB Documents Updated: 5 files
- BUSINESS.md: 2 files
  ✓ docs/kb/PK_BUSINESS.md
  ✓ docs/kb/MM_BUSINESS.md

- TECHNICAL.md: 1 file
  ✓ docs/kb/PICKO_APP_TECHNICAL.md

- Architecture: 1 file
  ✓ docs/kb/BE_CLEAN_ARCHITECTURE.md

- Overview:
  ✓ docs/kb/OVERVIEW.md

⚠️  Conflicts Resolved: 1
- docs/kb/PK_BUSINESS.md
  → Folder feature described differently in 2 changes
  → Resolution: Chronological (later change won: PK-2025-10-25)

🕐 Timestamp Updated:
- .consolidated: 2025-10-29T15:30:00.000Z

📝 Summary:
Consolidated 5 changes into KB. All changes merged successfully.
Next consolidation will process changes after 2025-10-29 15:30:00.
```

### Service-Specific Consolidation

```
╔══════════════════════════════════════════════╗
║ KB Consolidation Complete (PK only)         ║
╚══════════════════════════════════════════════╝

📊 Changes Processed: 3
- Service: PK (Picko)
- Since: 2025-10-20 10:00:00

📄 KB Documents Updated: 2 files
- docs/kb/PK_BUSINESS.md
- docs/kb/PICKO_APP_TECHNICAL.md

🆕 New Features Added:
- Folder organization
- Real-time bookmark sync
- Offline support

🔧 Technical Updates:
- Added Folder entity
- Added SyncService
- Added WebSocket integration
- Updated BookmarkService

✅ No conflicts
🕐 Timestamp: 2025-10-29T15:30:00.000Z
```

### Full Rebuild

```
╔══════════════════════════════════════════════╗
║ KB Full Rebuild Complete                    ║
╚══════════════════════════════════════════════╝

⚠️  Full rebuild: Regenerated entire KB from all changes

📊 Changes Processed: 47
- All time range
- All services

🏢 Services Rebuilt: 4
- PK (Picko): 25 changes
- MM (Melon Musk): 12 changes
- PLC (Palace): 8 changes
- BLOG: 2 changes

📄 KB Documents Regenerated: 10 files
- BUSINESS.md: 4 files
- TECHNICAL.md: 4 files
- Architecture: 2 files
- OVERVIEW.md: 1 file

⚠️  Conflicts Resolved: 7
(All resolved chronologically)

🕐 Timestamp: 2025-10-29T15:30:00.000Z

⚠️  Warning: Full rebuild is slow and should only be used for:
- Initial KB creation
- KB corruption recovery
- Major refactoring
```

---

## Conflict Resolution

**Chronological (default)**:
- Later changes overwrite earlier changes
- Most common strategy

**Additive**:
- Both changes merged (e.g., adding to lists)
- Used for new features

**Manual**:
- Agent can't auto-resolve
- Rare (< 1% of conflicts)
- Requires user review

---

## Change Log Strategy

**Event-Sourced Changes** (docs/changes/):
- Created by `/implement` command
- One folder per task (slug)
- Contains CHANGES.md, SPEC.md, PLAN.md
- Immutable historical records

**Snapshot KB** (docs/kb/):
- Updated by `/consolidate-kb` command
- Current state only (no phasing language)
- Factual, present tense
- Represents "what exists now"

**Flow**:
```
/implement → changes-documenter → docs/changes/{slug}/CHANGES.md
                                        ↓
                                    (accumulate)
                                        ↓
/consolidate-kb → kb-consolidator → docs/kb/{SERVICE}_BUSINESS.md
                                  → docs/kb/{SERVICE}_TECHNICAL.md
                                  → docs/rules/OVERVIEW.md
```

---

**Note**: Consolidation enforces snapshot principle - KB docs never have "Phase 1", "We will implement", or future tense. Only current state!
