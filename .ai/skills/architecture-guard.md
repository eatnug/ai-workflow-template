---
name: architecture-guard
description: Validates code changes against architecture rules. Checks layer boundaries, MUST/MUST NOT rules, and dependency rules. Activates before code writing to prevent violations.
---

# Architecture Guard Skill

**Purpose**: Prevent architecture violations before code is written

**When activated**: Before any code write operation

---

## ⚠️ CRITICAL: Path Whitelisting

**BEFORE ANY FILE WRITE**, validate the file path against the allowed patterns.

**NO EXCEPTIONS**: If path doesn't match whitelist → **BLOCK IMMEDIATELY**

---

## Validation Process

### 0. Load Structure Maps (FIRST!)

**ALWAYS read these first**:
1. `docs/rules/CODE_STRUCTURE_MAP.md` - Allowed file locations
2. `docs/rules/FE_CLEAN_ARCHITECTURE.md` (if frontend)
3. `docs/rules/BE_CLEAN_ARCHITECTURE.md` (if backend)

**These documents are the source of truth for file placement.**

### 1. Validate File Path (BEFORE ANYTHING ELSE)

Check if file path matches **allowed patterns**.

#### Frontend Path Whitelist

```typescript
const FRONTEND_ALLOWED_PATHS = {
  // Presentation Layer
  'presentation/components/domain/': /^.*\/presentation\/components\/domain\/[A-Z][a-zA-Z]*\.(tsx|ts)$/,
  'presentation/components/common/': /^.*\/presentation\/components\/common\/[A-Z][a-zA-Z]*\.(tsx|ts)$/,
  'presentation/components/layout/': /^.*\/presentation\/components\/layout\/[A-Z][a-zA-Z]*\.(tsx|ts)$/,
  'presentation/pages/': /^.*\/presentation\/pages\/[A-Z][a-zA-Z]*Page\.(tsx|ts)$/,

  // Application Layer
  'application/viewmodels/': /^.*\/application\/viewmodels\/[A-Z][a-zA-Z]*ViewModel\.ts$/,
  'application/use-cases/ports/': /^.*\/application\/use-cases\/ports\/I[A-Z][a-zA-Z]*UseCase\.ts$/,
  'application/use-cases/implementations/': /^.*\/application\/use-cases\/implementations\/[A-Z][a-zA-Z]*UseCase\.ts$/,
  'application/repositories/ports/': /^.*\/application\/repositories\/ports\/I[A-Z][a-zA-Z]*Repository\.ts$/,

  // Domain Layer
  'domain/entities/': /^.*\/domain\/entities\/[A-Z][a-zA-Z]*\.ts$/,
  'domain/value-objects/': /^.*\/domain\/value-objects\/[A-Z][a-zA-Z]*\.ts$/,
  'domain/policies/': /^.*\/domain\/policies\/[A-Z][a-zA-Z]*(Policy|Rule)\.ts$/,

  // Adapters Layer
  'adapters/outbound/repositories/': /^.*\/adapters\/outbound\/repositories\/[A-Z][a-zA-Z]*(Repository|Adapter)\.ts$/,
  'adapters/outbound/navigation/': /^.*\/adapters\/outbound\/navigation\/[A-Z][a-zA-Z]*Adapter\.ts$/,

  // Infrastructure Layer
  'infrastructure/di/': /^.*\/infrastructure\/di\/.*\.tsx?$/,
  'infrastructure/routing/': /^.*\/infrastructure\/routing\/.*\.tsx?$/,
  'infrastructure/config/': /^.*\/infrastructure\/config\/.*\.ts$/,
}
```

#### Backend Path Whitelist

```typescript
const BACKEND_ALLOWED_PATHS = {
  // Domain Layer
  'domain/entities/': /^api\/src\/[^\/]+\/domain\/entities\/[A-Z][a-zA-Z]*\.entity\.ts$/,
  'domain/policies/': /^api\/src\/[^\/]+\/domain\/policies\/[A-Z][a-zA-Z]*(Policy|Rule)\.ts$/,
  'domain/errors/': /^api\/src\/[^\/]+\/domain\/errors\/[A-Z][a-zA-Z]*(Exception|Error)\.ts$/,

  // Application Layer - DTOs
  'application/dto/': /^api\/src\/[^\/]+\/application\/dto\/(create|update|response)-[a-z-]+\.dto\.ts$/,

  // Application Layer - Ports
  'application/ports/inbound/': /^api\/src\/[^\/]+\/application\/ports\/inbound\/I[A-Z][a-zA-Z]*UseCase\.ts$/,
  'application/ports/outbound/': /^api\/src\/[^\/]+\/application\/ports\/outbound\/I[A-Z][a-zA-Z]*Repository\.ts$/,

  // Application Layer - UseCases
  'application/use-cases/': /^api\/src\/[^\/]+\/application\/use-cases\/[A-Z][a-zA-Z]*UseCase\.ts$/,

  // Application Layer - Services (utility only)
  'application/services/': /^api\/src\/[^\/]+\/application\/services\/[A-Z][a-zA-Z]*Service\.ts$/,

  // Adapters - Inbound
  'adapters/inbound/controllers/': /^api\/src\/[^\/]+\/adapters\/inbound\/controllers\/[a-z-]+\.controller\.ts$/,
  'adapters/inbound/dto/': /^api\/src\/[^\/]+\/adapters\/inbound\/dto\/[a-z-]+(request|response)\.dto\.ts$/,
  'adapters/inbound/guards/': /^api\/src\/[^\/]+\/adapters\/inbound\/guards\/[A-Z][a-zA-Z]*Guard\.ts$/,
  'adapters/inbound/filters/': /^api\/src\/[^\/]+\/adapters\/inbound\/filters\/[A-Z][a-zA-Z]*Filter\.ts$/,
  'adapters/inbound/strategies/': /^api\/src\/[^\/]+\/adapters\/inbound\/strategies\/[A-Z][a-zA-Z]*Strategy\.ts$/,

  // Adapters - Outbound
  'adapters/outbound/repositories/': /^api\/src\/[^\/]+\/adapters\/outbound\/repositories\/[A-Z][a-zA-Z]*(Prisma|InMemory|Redis)Repository\.ts$/,

  // Infrastructure
  'infrastructure/prisma/': /^api\/src\/[^\/]+\/infrastructure\/prisma\/.*\.ts$/,

  // Module
  'module': /^api\/src\/[^\/]+\/[a-z-]+\.module\.ts$/,
}
```

### 2. Path Validation Algorithm

```typescript
function validateFilePath(filePath: string): ValidationResult {
  // Step 1: Determine if frontend or backend
  const isFrontend = /\/(picko-app|picko-web|palace-web|melon-musk|blog)\//.test(filePath)
  const isBackend = /^api\/src\//.test(filePath)

  if (!isFrontend && !isBackend) {
    return {
      valid: false,
      error: "File must be in frontend app or api/src/ directory"
    }
  }

  // Step 2: Check against whitelist
  const whitelist = isFrontend ? FRONTEND_ALLOWED_PATHS : BACKEND_ALLOWED_PATHS

  for (const [location, pattern] of Object.entries(whitelist)) {
    if (pattern.test(filePath)) {
      return {
        valid: true,
        layer: extractLayer(location),
        location: location
      }
    }
  }

  // Step 3: Path not in whitelist - REJECT
  return {
    valid: false,
    error: "Path does not match any allowed pattern",
    suggestion: suggestCorrectLocation(filePath, whitelist)
  }
}
```

### 3. Block Invalid Paths

If `validateFilePath()` returns `valid: false`:

```markdown
🚫 FILE PATH REJECTED

**Attempted path**: picko-app/src/services/BookmarkService.ts

**Reason**: Path does not match allowed patterns

**Problem**:
- File type: Service
- Current location: src/services/
- This violates Clean Architecture structure

**Correct location** (from CODE_STRUCTURE_MAP.md):
Services belong in: `application/viewmodels/` OR `application/use-cases/implementations/`

**Suggested paths**:
1. application/viewmodels/BookmarkViewModel.ts (if UI state management)
2. application/use-cases/implementations/GetBookmarksUseCase.ts (if business operation)

**Reference**: docs/rules/CODE_STRUCTURE_MAP.md

❌ **CANNOT PROCEED - Fix file path first**
```

### 4. Load Architecture Rules (After path validation)

Based on file location, load relevant architecture doc:

**Frontend file** (in `picko-app/`, `picko-web/`, `melon-musk/`, `palace-web/`, `blog/`):
- Read `docs/rules/FE_CLEAN_ARCHITECTURE.md`

**Backend file** (in `api/`):
- Read `docs/rules/BE_CLEAN_ARCHITECTURE.md`

**Extract**:
- MUST rules
- MUST NOT rules
- Layer boundaries
- Dependency rules
- Naming conventions

### 2. Check Target Location

**Verify file path matches architecture**:

Frontend:
```
✅ DTOs in application/dto/
✅ Hooks in adapters/inbound/hooks/
✅ Services in application/services/
✅ Pages in presentation/pages/
✅ Components in presentation/components/{common,domain,layout}/
✅ CSS in presentation/theme/
✅ Config in infrastructure/config/

❌ DTOs in domain/
❌ Hooks in presentation/
❌ CSS in src root
```

Backend:
```
✅ DTOs in application/dto/
✅ Controllers in adapters/inbound/controllers/
✅ Services in application/services/
✅ Repositories in adapters/outbound/repositories/
✅ Domain entities in domain/entities/
✅ Prisma clients in infrastructure/prisma/

❌ DTOs in domain/
❌ Services calling Prisma directly
❌ Controllers in wrong layer
```

### 3. Validate Dependencies

Check that code doesn't create reverse dependencies or violate layer rules.

**Frontend dependency rules**:
```
✅ presentation → adapters → application → domain
✅ Pages → Hooks → Services
✅ Components → Props only (no service access)

❌ domain → application (reverse!)
❌ Pages → useDeps() directly
❌ Components → useD

eps() directly
```

**Backend dependency rules**:
```
✅ adapters → application → domain
✅ Services → Ports (interfaces)
✅ Repositories → implement Ports

❌ domain → application (reverse!)
❌ Services → Prisma directly
❌ Services → concrete Repository class
```

### 4. Check MUST/MUST NOT Rules

**Common MUST rules**:
- Frontend: "MUST use DateTimeFormatter for dates"
- Frontend: "MUST use ApiClient for API calls"
- Frontend: "MUST use navigation port, not useNavigate directly"
- Backend: "MUST use Ports for service dependencies"
- Backend: "MUST use @Inject(SYMBOL) for dependency injection"

**Common MUST NOT rules**:
- Frontend: "MUST NOT call useDeps() in Pages"
- Frontend: "MUST NOT access services from Components"
- Backend: "MUST NOT access Prisma from Services"
- Backend: "MUST NOT cross database schemas"

### 5. Report Violations

If violation detected:

```markdown
❌ ARCHITECTURE VIOLATION DETECTED

**Issue**: Page calling useDeps() directly
**Location**: picko-app/src/presentation/pages/BookmarkPage.tsx:45
**Rule**: Pages MUST NOT call useDeps() directly (from FE_CLEAN_ARCHITECTURE.md)

**Current code**:
```typescript
export function BookmarkPage() {
  const { bookmarkService } = useDeps()  // VIOLATION!
}
```

**Correct approach**:
Create a hook in adapters/inbound/hooks/useBookmarks.ts:
```typescript
export function useBookmarks() {
  const { bookmarkService } = useDeps()
  // ... hook logic
}

// Then in Page:
export function BookmarkPage() {
  const { bookmarks } = useBookmarks()  // Correct!
}
```

**Cannot proceed with code writing until resolved.**
```

---

## Common Violations & Fixes

### Frontend Violations

#### ❌ Page calling useDeps()

**Violation**:
```typescript
export function TodoPage() {
  const { todoService } = useDeps()  // Skip hook layer
}
```

**Fix**:
```typescript
// Create hook: adapters/inbound/hooks/useTodos.ts
export function useTodos() {
  const { todoService } = useDeps()
  // ... logic
}

// Use in page:
export function TodoPage() {
  const { todos } = useTodos()  // Correct!
}
```

#### ❌ Hook not using navigation port

**Violation**:
```typescript
export function useTodos() {
  const navigate = useNavigate()  // Direct routing dependency
}
```

**Fix**:
```typescript
export function useTodos() {
  const { navigation } = useDeps()  // Use port
  navigation.navigateToTodoList()
}
```

#### ❌ DTO in domain layer

**Violation**:
```typescript
// domain/dto/create-todo.dto.ts
export interface CreateTodoDto { ... }
```

**Fix**:
```typescript
// application/dto/create-todo.dto.ts
export interface CreateTodoDto { ... }
```

### Backend Violations

#### ❌ Service without port

**Violation**:
```typescript
export class TodoService {
  constructor(private repository: TodoPrismaRepository) {}  // Concrete class!
}
```

**Fix**:
```typescript
export class TodoService {
  constructor(
    @Inject(TODO_REPOSITORY) private repository: ITodoRepository  // Port!
  ) {}
}
```

#### ❌ Service calling infrastructure

**Violation**:
```typescript
export class TodoService {
  constructor(private prisma: PrismaClient) {}  // Direct infra!
}
```

**Fix**:
```typescript
export class TodoService {
  constructor(
    @Inject(TODO_REPOSITORY) private repository: ITodoRepository
  ) {}
}
```

#### ❌ Cross-schema access

**Violation**:
```typescript
// In Picko service, accessing Melon Musk schema
return this.prisma.melon_musk_user.findMany()  // Different schema!
```

**Fix**:
```typescript
// Create shared service or use appropriate Prisma client
return this.prisma.picko_user.findMany()  // Same schema
```

---

## Layer Responsibilities

### Frontend Layers

| Layer | Location | Responsibility | Can depend on |
|-------|----------|----------------|---------------|
| **Presentation** | `presentation/` | UI components, pages | Adapters |
| **Adapters (inbound)** | `adapters/inbound/hooks/` | Hooks, UI logic | Application |
| **Application** | `application/services/` | Business logic | Domain |
| **Domain** | `domain/entities/` | Business entities | Nothing |

**Flow**: User → Page → Hook → Service → Domain

### Backend Layers

| Layer | Location | Responsibility | Can depend on |
|-------|----------|----------------|---------------|
| **Adapters (inbound)** | `adapters/inbound/controllers/` | HTTP controllers | Application |
| **Application** | `application/services/` | Business logic, use cases | Domain |
| **Domain** | `domain/entities/` | Business entities | Nothing |
| **Adapters (outbound)** | `adapters/outbound/repositories/` | Data persistence | Domain (via Ports) |
| **Infrastructure** | `infrastructure/` | External concerns | All |

**Flow**: HTTP → Controller → Service → Repository → Database

---

## Validation Checklist

Before allowing code write:

### Frontend
- [ ] DTO location: `application/dto/` (NOT domain)
- [ ] Hook location: `adapters/inbound/hooks/`
- [ ] Page dependencies: Only hooks (NOT useDeps)
- [ ] Component dependencies: Only props (NO services)
- [ ] Service dependencies: Only Ports
- [ ] Navigation: Via navigation port (NOT useNavigate)
- [ ] CSS location: `presentation/theme/`
- [ ] Config location: `infrastructure/config/`

### Backend
- [ ] DTO location: `application/dto/` (NOT domain)
- [ ] Controller location: `adapters/inbound/controllers/`
- [ ] Service dependencies: Only Ports (use @Inject)
- [ ] Repository: Implements Port interface
- [ ] Repository location: `adapters/outbound/repositories/`
- [ ] Prisma client: `infrastructure/prisma/`
- [ ] Schema isolation: No cross-schema access
- [ ] Entity location: `domain/entities/`

---

## Auto-Fix Suggestions

When possible, suggest automatic fixes:

**Example**:
```
Detected: DTO in domain/dto/
Suggestion: Move to application/dto/
  From: domain/dto/CreateTodoDto.ts
  To:   application/dto/CreateTodoDto.ts

Would you like me to move this file automatically? [yes/no]
```

---

## Integration with Other Skills

- Works with **codebase-conventions**: Respects layer boundaries in searches
- Feeds **code-writer**: Provides architecture rules to follow
- Works with **sync-keeper**: Ensures code follows documented architecture

---

**Remember**: It's easier to prevent violations than to fix them later. Block before write, not after.
