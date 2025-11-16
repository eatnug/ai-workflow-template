# Spec: [Feature Name]

**Date**: YYYY-MM-DD
**Author**: [Your Name]
**Status**: Draft | Approved | Implemented
**Services**: [SERVICE_ID] (e.g., PK, MM, PL, or PK+MM for cross-service)
**Slug**: [SERVICE_ID]-YYYY-MM-DD-[feature-name]

> **Writing Style**: Be concise. Only essential information. Use bullet points. Avoid verbosity.

> **Code Documentation Standard**: DO NOT write actual implementation code in this document. Maximum detail level:
> - **Pseudo code** for logic explanation
> - **Simple interfaces** for contracts (no implementation)
> - **JSON** for data structures (when possible)
> - **Text diagrams** for architecture (folder trees, etc.)
>
> Example pseudo code (maximum detail):
> ```
> SomeService
>     SomeMethod(paramA, paramB): result {
>         validate parameters
>         fetch data from repository
>         transform according to business rules
>         return processed result
>     }
> ```

---

## Overview

Brief description (2-3 sentences) of what we're building and why.

---

## Requirements

### Functional Requirements

1. **FR-1**: Description
2. **FR-2**: Description

### Non-Functional Requirements

1. **NFR-1**: Performance, security, etc.

---

## UI Requirements

(Skip if not a UI feature. This section is optimized for Figma design generation.)

### Pages/Screens

**[Page Name]** (Platform: Mobile/Web/Both | Type: New/Update)
- **Purpose**: What this page should do
- **Should do**:
  - Action 1
  - Action 2
- **Layout**: Layout description
- **Main elements**:
  - Element 1
  - Element 2
- **States**: State 1, State 2

### Modals/Dialogs

**[Modal Name]** (Platform: Mobile/Web/Both | Type: Modal/Bottom Sheet/Dialog)
- **Purpose**: What this modal should do
- **Should do**:
  - Action 1
  - Action 2
- **Layout**: Modal size and positioning
- **Main elements**:
  - Element 1
  - Element 2
- **Interactions**:
  - Interaction 1
  - Interaction 2
- **States**: State 1, State 2

### Components

**[Component Name]**
- **Purpose**: What this component does
- **Complexity**: Simple/Medium/Complex
- **Reusable**: Yes/No
- **Main elements**:
  - Element 1
  - Element 2

### User Flows

**Flow 1: [Flow Name]**
1. Step 1
2. Step 2
3. Step 3

**Touchpoints**: Page A → Modal B

### Figma Design

- [ ] Design needed: Yes/No
- [ ] Priority: High/Medium/Low
- **Reason**: Why design is/isn't needed
- **Design focus**:
  - Focus area 1
  - Focus area 2
- **Figma link**: [URL]
- **Node ID**: [ID]

---

## Success Criteria

How do we know this is done?

- [ ] Criterion 1
- [ ] Criterion 2

---

## Impact Analysis

### Affected Modules

- Module 1: How it's affected
- Module 2: How it's affected

### Dependencies

- Dependency 1
- Dependency 2

---

## Risks & Mitigations

| Risk | Severity | Mitigation |
|------|----------|------------|
| Risk 1 | High | How to mitigate |

---

## Out of Scope

What we're explicitly NOT doing:

- Item 1
- Item 2
