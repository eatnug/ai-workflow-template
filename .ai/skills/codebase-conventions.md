---
name: codebase-conventions
description: Automatically guides codebase exploration. Provides smart search patterns, directory structure knowledge, and anti-patterns to avoid. Activates when searching or analyzing code.
---

# Codebase Conventions Skill

**Purpose**: Guide agents to search and read code efficiently

**When activated**: Agent performs codebase search, pattern extraction, or file reading

---

## Smart Search Patterns

### By Feature Type

```bash
# Date handling
Grep "DateTimeFormatter|formatDate" --type ts

# API calls
Grep "ApiClient|fetch.*api" --type ts

# React hooks
Glob "**/hooks/use*.{ts,tsx}"

# Services
Glob "**/services/*Service.ts"

# Components
Glob "**/components/**/*.tsx"

# Repositories
Glob "**/repositories/*Repository.ts"
```

### By Layer (Clean Architecture)

```bash
# Frontend DTOs
Glob "**/application/dto/**/*.ts"

# Backend Controllers
Glob "**/adapters/inbound/controllers/**/*.ts"

# Repositories (outbound adapters)
Glob "**/adapters/outbound/repositories/**/*.ts"

# Domain entities
Glob "**/domain/entities/**/*.ts"

# Services (application layer)
Glob "**/application/services/**/*.ts"
```

---

## Context Loading Rules

### 1. Avoid Over-Loading

- Use `head_limit` with Grep to preview results first
- Don't read entire files without purpose
- Start with interfaces/types, then implementation

Example:
```bash
# First: Preview matches
Grep "BookmarkService" --type ts --output_mode files_with_matches --head_limit 10

# Then: Read specific files
Read specific/file/path.ts
```

### 2. File Size Check

Before reading large files:
```bash
# Check file size first
Bash "wc -l path/to/large-file.ts"

# If > 500 lines, read strategically with offset/limit
Read path/to/large-file.ts --offset 0 --limit 100
```

### 3. Read Strategically

**Order of reading**:
1. Interfaces/types first (understanding)
2. Class/function signatures (structure)
3. Implementation details (if needed)

### 4. Parallel Reads

When you need to read multiple related files, read them in one message:
```
Read fileA.ts
Read fileB.ts
Read fileC.ts
```
(All in one response, not separate messages)

---

## Pattern Extraction

When finding existing implementations:

**Extract**:
- Function signatures
- Class structures
- Naming patterns
- Error handling patterns

**Report with file:line format**:
```
Found in BookmarkService.ts:45
Found in FolderRepository.ts:23
```

**Return minimal code snippets**:
- Don't return entire files
- Extract only relevant patterns
- Show structure, not full implementation

---

## Anti-Patterns to Avoid

### ❌ Don't Do This

1. **Reading entire files without purpose**
   ```
   Read every/file/in/search/results.ts
   ```

2. **Loading all search results**
   ```
   Grep "something" --output_mode content
   # Returns 10,000 lines
   ```

3. **Searching without layer context**
   ```
   Grep "Service"  # Too broad, returns everything
   ```

4. **Ignoring architecture boundaries**
   ```
   # Reading presentation layer when task is backend
   Read picko-app/src/presentation/components/Something.tsx
   ```

---

## Best Practices

### ✅ Do This

1. **Targeted searches**
   ```
   Grep "BookmarkService" --glob "**/application/services/**/*.ts" --head_limit 5
   ```

2. **Layer-aware searching**
   ```
   # Backend task? Search backend only
   Grep "Folder" --glob "api/src/**/*.ts"
   ```

3. **Progressive refinement**
   ```
   # Step 1: Find files
   Glob "**/Bookmark*.ts"

   # Step 2: Grep for specific pattern in those files
   Grep "createBookmark" --glob "**/Bookmark*.ts"

   # Step 3: Read specific file
   Read api/src/application/services/BookmarkService.ts
   ```

4. **Context-appropriate depth**
   - Spec phase: High-level search, understand what exists
   - Plan phase: Detailed search, find exact files/patterns
   - Implement phase: Deep search, extract utilities and patterns

---

## Usage Examples

### Finding Existing Features

```bash
# What: Find all bookmark-related code
# How: Start broad, narrow down

# Step 1: Find files
Glob "**/*[Bb]ookmark*.{ts,tsx}"

# Step 2: Find services
Grep "class.*BookmarkService" --type ts

# Step 3: Read service
Read api/src/application/services/BookmarkService.ts --limit 50
```

### Extracting Patterns

```bash
# What: Understand how services use repositories
# How: Find pattern, extract structure

# Step 1: Find service
Grep "class BookmarkService" --type ts -n

# Step 2: Read constructor only (where dependencies injected)
Read api/src/application/services/BookmarkService.ts --offset 15 --limit 10

# Step 3: Note pattern
# "Services depend on Ports via @Inject(SYMBOL)"
```

### Finding Utilities

```bash
# What: Check if date formatter exists
# How: Search for common utility names

Grep "DateTimeFormatter|formatDate|dateFormat" --type ts --glob "**/utils/**/*.ts"

# If found: Note file:line and reuse
# If not found: OK to create new util
```

---

## Integration with Other Skills

- Works with **architecture-guard**: Search results respect layer boundaries
- Works with **docs-conventions**: Load appropriate context based on phase
- Feeds **code-writer**: Provides patterns to follow

---

**Remember**: The goal is to understand the codebase efficiently, not to read everything. Search smart, read targeted, extract patterns.
