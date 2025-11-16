---
description: Phase 4: Consolidate changes into KB to update knowledge base
---

# /consolidate-kb Command

Consolidate event-sourced change records into snapshot KB documents. Merges changes chronologically and updates BUSINESS.md, TECHNICAL.md, and OVERVIEW.md files.

**Usage**: `/consolidate-kb [--full]`

**Examples**:
- `/consolidate-kb` - Consolidate all new changes (incremental)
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
    kb: "docs/kb/",
    output: {
      changes: "docs/changes/"
    }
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

    ${fullRebuild ? "Mode: Full rebuild" : "Mode: Incremental (new changes only)"}

    Project Config:
    ${JSON.stringify(projectConfig, null, 2)}

    Process:
    1. Read last consolidation timestamp (.consolidated)
    2. Find all change documents since last consolidation
       (or all changes if --full rebuild)
    3. Group changes by affected areas/modules
    4. Extract business and technical updates from changes
    5. Update KB documents in docs/kb/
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
   ├─ docs/changes/2025-10-21-user-folders/CHANGES.md
   ├─ docs/changes/2025-10-25-real-time-sync/CHANGES.md
   └─ docs/changes/2025-10-27-data-export/CHANGES.md

3. Group by module
   ├─ Auth: 1 change
   └─ Storage: 2 changes

4. Extract updates
   ├─ Business: "Folder organization, Real-time sync"
   └─ Technical: "Folder entity, SyncService, WebSocket"

5. Update KB docs
   ├─ docs/kb/BUSINESS.md (merged changes)
   ├─ docs/kb/TECHNICAL.md (merged changes)
   └─ docs/kb/OVERVIEW.md (updated project summary)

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

📄 KB Documents Updated: 3 files
- docs/kb/BUSINESS.md
- docs/kb/TECHNICAL.md
- docs/kb/OVERVIEW.md

⚠️  Conflicts Resolved: 1
- docs/kb/BUSINESS.md
  → Folder feature described differently in 2 changes
  → Resolution: Chronological (later change won: 2025-10-25)

🕐 Timestamp Updated:
- .consolidated: 2025-10-29T15:30:00.000Z

📝 Summary:
Consolidated 5 changes into KB. All changes merged successfully.
Next consolidation will process changes after 2025-10-29 15:30:00.
```


### Full Rebuild

```
╔══════════════════════════════════════════════╗
║ KB Full Rebuild Complete                    ║
╚══════════════════════════════════════════════╝

⚠️  Full rebuild: Regenerated entire KB from all changes

📊 Changes Processed: 47
- All time range
- All modules

📄 KB Documents Regenerated: 3 files
- BUSINESS.md
- TECHNICAL.md
- OVERVIEW.md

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
/consolidate-kb → kb-consolidator → docs/kb/BUSINESS.md
                                  → docs/kb/TECHNICAL.md
                                  → docs/kb/OVERVIEW.md
```

---

**Note**: Consolidation enforces snapshot principle - KB docs never have "Phase 1", "We will implement", or future tense. Only current state!
