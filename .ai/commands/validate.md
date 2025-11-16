---
description: Verify implementation: Run tests + check spec compliance + validate architecture (ThirdCommit project)
---

# /validate Command

Run comprehensive validation checks: architecture compliance, tests, spec alignment, and doc synchronization.

**Usage**: `/validate [--scope=full|changes] [--slug=<slug>]`

**Examples**:
- `/validate` - Validate recent changes only
- `/validate --scope=full` - Full codebase audit
- `/validate --slug=PK-2025-10-29-bookmark-folders` - Validate specific feature

---

## When to Use

**Automatic validation during /implement**: Validation runs automatically after each task during implementation. You typically don't need to run this manually.

**Use /validate for**:
- **Periodic audits**: Full codebase architecture review
- **Pre-merge checks**: Validate changes before creating PR
- **Architecture reviews**: Check compliance across all services
- **Ad-hoc verification**: Validate specific feature implementation

---

## Project Configuration

```typescript
const projectConfig = {
  phase: "3",  // Validate = Full context (Phase 1+2+3)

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
    specs: "docs/specs/",
    plans: "docs/plans/"
  },

  codebaseMap: {
    source: {
      backend: "api/src/",
      frontends: ["picko-app/src/", "picko-web/src/", "palace-web/src/", "melon-musk/src/", "blog/src/"]
    },
    conventions: {
      services: "**/application/services/**/*Service.ts",
      repositories: "**/adapters/outbound/repositories/**/*Repository.ts",
      controllers: "**/adapters/inbound/controllers/**/*Controller.ts",
      hooks: "**/adapters/inbound/hooks/use*.{ts,tsx}",
      components: "**/presentation/components/**/*.tsx",
      pages: "**/presentation/pages/**/*.tsx"
    }
  },

  testCommand: "pnpm run test",
  typeCheckCommand: "pnpm run type-check",  // CRITICAL: Uses --strict flag to catch all type errors
  buildCommand: "pnpm run build",  // Runs type-check automatically before build

  validationRules: {
    architecture: {
      enforceLayerBoundaries: true,
      allowedDependencies: {
        presentation: ["adapters", "application", "domain"],
        adapters: ["application", "domain"],
        application: ["domain"],
        domain: []
      }
    },
    mustRules: [
      "Services MUST be in application/services/",
      "Repositories MUST be in adapters/outbound/repositories/",
      "Controllers MUST be in adapters/inbound/controllers/",
      "Entities MUST be in domain/entities/",
      "All ports MUST be interfaces"
    ],
    mustNotRules: [
      "Domain MUST NOT depend on any outer layer",
      "Application MUST NOT depend on adapters",
      "Presentation MUST NOT import from domain directly (use adapters)",
      "No circular dependencies allowed"
    ]
  },

  serviceMapping: {
    "PK": ["picko-app", "picko-web"],
    "MM": ["melon-musk"],
    "PLC": ["palace-web"],
    "BLOG": ["blog"]
  }
}
```

## Execute

```typescript
Task({
  subagent_type: "validator",
  description: "Run comprehensive validation",
  prompt: `
    Validate implementation against architecture rules, tests, and spec.

    Scope: "${scope || 'changes'}"  // 'full' or 'changes'
    ${slug ? `Slug: "${slug}"` : ''}

    Project Config:
    ${JSON.stringify(projectConfig, null, 2)}

    Process:
    1. Determine scope (full codebase or recent changes only)
    2. Type checking (${projectConfig.typeCheckCommand}):
       - Run TypeScript compiler with --strict flag
       - Catches all type errors that IDE would show
       - Zero tolerance for type errors
    3. Architecture validation:
       - Check layer boundaries
       - Verify MUST/MUST NOT rules
       - Find circular dependencies
       - Validate file conventions
    4. Run tests (${projectConfig.testCommand})
    5. Check spec compliance (if slug provided)
    6. Verify doc synchronization
    7. Run build (${projectConfig.buildCommand})
    8. Generate validation report

    Return ValidatorOutput
  `
})
```

## Output Examples

### Recent Changes Validation (Default)

```
╔══════════════════════════════════════════════╗
║ Validation Report - Recent Changes          ║
╚══════════════════════════════════════════════╝

📊 Scope: Git changes (12 files)

🔍 Type Check: ✅ PASSED
- TypeScript: ✅ No errors (--strict mode)
- Catches all IDE-visible type errors
- Duration: 2.1s

🏗️  Architecture: ✅ PASSED
- Layer boundaries: ✅ All correct
- File conventions: ✅ Compliant
- Dependency rules: ✅ No violations
- Circular dependencies: ✅ None found

🧪 Tests: ✅ PASSED
- Total: 347 tests
- Passed: 347
- Failed: 0
- Coverage: 87.3% (+2.1%)
- Duration: 12.4s

🔨 Build: ✅ SUCCESS
- Vite build: ✅ No errors
- ESLint: ✅ No errors
- Build time: 8.2s

📝 Summary:
✅ All validations passed
✅ Ready for commit/merge
```

### Full Codebase Audit

```
╔══════════════════════════════════════════════╗
║ Validation Report - Full Codebase Audit     ║
╚══════════════════════════════════════════════╝

📊 Scope: All services (4 services, 1,247 files)

🏗️  Architecture: ⚠️  WARNINGS (1)
- Layer boundaries: ✅ 1,245/1,247 files compliant
- File conventions: ✅ All correct
- Dependency rules: ⚠️  1 warning
- Circular dependencies: ✅ None found

⚠️  Warnings:
1. picko-app/src/presentation/pages/BookmarkDetail.tsx:23
   → Importing from domain layer directly
   → Should use adapter hook instead
   → Fix: Import from adapters/inbound/hooks/useBookmarks

🧪 Tests: ✅ PASSED
- Total: 2,891 tests
- Passed: 2,891
- Failed: 0
- Coverage: 84.7%
- Duration: 45.2s

🔨 Build: ✅ SUCCESS
- Services built: 5/5
- TypeScript: ✅ No errors
- ESLint: ✅ No errors
- Total build time: 32.1s

📝 Summary:
⚠️  1 architectural warning found
✅ All tests passing
✅ Build successful
→ Recommendation: Fix architectural warning before next release
```

### Validation with Spec Compliance Check

```
╔══════════════════════════════════════════════╗
║ Validation Report - PK-2025-10-29-folders   ║
╚══════════════════════════════════════════════╝

📊 Scope: Feature implementation (12 files)

🏗️  Architecture: ✅ PASSED
- Layer boundaries: ✅ All correct
- File conventions: ✅ Compliant
- Dependency rules: ✅ No violations

🧪 Tests: ✅ PASSED (30/30)
- Unit tests: 18/18 ✅
- Integration tests: 12/12 ✅
- Coverage: 92.1%

📋 Spec Compliance: ✅ COMPLETE
- Requirements implemented: 8/8 ✅
  ✅ Folder CRUD operations
  ✅ Nested folder support
  ✅ Drag & drop reordering
  ✅ Bookmark assignment
  ✅ Empty folder handling
  ✅ Folder icons
  ✅ Search within folders
  ✅ Folder sync across devices

🔨 Build: ✅ SUCCESS

📝 Summary:
✅ All requirements implemented
✅ Architecture compliant
✅ All tests passing
✅ Ready for deployment
```

### Failed Validation Example

```
╔══════════════════════════════════════════════╗
║ Validation Report - Recent Changes          ║
╚══════════════════════════════════════════════╝

📊 Scope: Git changes (8 files)

🏗️  Architecture: ❌ FAILED (2 violations)
❌ Violation 1: Layer boundary violation
   File: api/src/picko/application/services/FolderService.ts:45
   Issue: Service importing from adapters layer
   Rule: Application MUST NOT depend on adapters
   Fix: Use dependency injection via ports

❌ Violation 2: File convention violation
   File: api/src/picko/domain/FolderHelper.ts
   Issue: Helper utility in domain layer
   Rule: Domain should only contain entities and value objects
   Fix: Move to application/utils/

🧪 Tests: ❌ FAILED (3 failing)
- Total: 347 tests
- Passed: 344
- Failed: 3
- Coverage: 85.2%

❌ Failed Tests:
1. FolderService.test.ts:142
   → "should delete empty folder"
   → Expected repository.delete to be called once
   → Actual: called 0 times

2. FolderService.test.ts:156
   → "should throw error when deleting non-empty folder"
   → Expected ValidationException
   → Actual: No error thrown

3. FolderRepository.test.ts:89
   → "should find folders by user ID"
   → TypeError: Cannot read property 'id' of undefined

🔨 Build: ⚠️  WARNINGS
- TypeScript: 2 warnings
  ⚠️  Unused variable 'folderId' at FolderService.ts:67
  ⚠️  Implicit 'any' type at FolderController.ts:34

📝 Summary:
❌ 2 architecture violations - MUST FIX
❌ 3 tests failing - MUST FIX
⚠️  Build warnings - SHOULD FIX

→ Fix violations and failing tests before committing
```

---

## Validation Scopes

**`--scope=changes` (default)**:
- Validates only files in `git diff`
- Fast (< 30 seconds typically)
- Use before commits/PRs
- Checks recent work

**`--scope=full`**:
- Validates entire codebase
- Slower (1-2 minutes for large codebases)
- Use for periodic audits
- Finds cross-service issues

**`--slug=<slug>` (optional)**:
- Validates specific feature
- Checks spec compliance
- Verifies all requirements implemented
- Use for final feature verification

---

**Note**: During `/implement`, validation runs automatically after each task. Manual `/validate` is only needed for audits and pre-merge checks!
