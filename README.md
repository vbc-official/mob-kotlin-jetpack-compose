# Modern Android UI with Kotlin, Jetpack Compose, and StateFlow (Giao diện Android Hiện đại với Kotlin, Jetpack Compose và StateFlow)

> **Category / Danh mục:** Mobile, Desktop & Extensions | **Repository:** `vbc-official/mob-kotlin-jetpack-compose` | **License:** MIT

- **EN:** Architects modern Android interfaces with Jetpack Compose, Unidirectional Data Flow, Hilt dependency injection, and lifecycle-aware StateFlow collection.
- **VI:** **Giao diện Android Hiện đại với Kotlin, Jetpack Compose và StateFlow** - Kiến trúc giao diện Android hiện đại bằng Jetpack Compose, luồng dữ liệu một chiều Unidirectional Data Flow, Hilt dependency injection và thu thập StateFlow theo vòng đời.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Modern Android UI with Kotlin, Jetpack Compose, and StateFlow** (**Giao diện Android Hiện đại với Kotlin, Jetpack Compose và StateFlow**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Building new Android screens or migrating XML Views to Jetpack Compose.
- Implementing ViewModel state management with StateFlow and SharedFlow.
- Eliminating excessive Compose recompositions and janky LazyColumn scrolling.

**Sample Prompts (EN / VI):**
- *"Use `mob-kotlin-jetpack-compose` to execute Modern Android UI with Kotlin, Jetpack Compose, and StateFlow for my current project."*
- *"Áp dụng skill `mob-kotlin-jetpack-compose` (Giao diện Android Hiện đại với Kotlin, Jetpack Compose và StateFlow) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Modern Android UI with Kotlin, Jetpack Compose, and StateFlow."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Follow Unidirectional Data Flow: ViewModel exposes an immutable StateFlow<UiState> and accepts typed UiEvent actions.
- Collect flows in Compose using collectAsStateWithLifecycle() to stop upstream work in background.
- Keep Composables stateless by hoisting state and passing lambdas for user actions.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Android SDK Targets** | minSdk, targetSdk, Kotlin version, and Compose BOM version. |
| **DI & Async Stack** | Hilt or Koin setup, Coroutines dispatchers, and Retrofit/Ktor clients. |
| **Navigation Setup** | Jetpack Navigation Compose (type-safe routes) or Voyager/Decompose. |
| **UI State Requirements** | Screen states, one-time effects (snackbars, navigation), and pagination. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Android SDK Targets": "<minSdk, targetSdk, Kotlin version, and Compose B>",
  "DI & Async Stack": "<Hilt or Koin setup, Coroutines dispatchers, and >",
  "Navigation Setup": "<Jetpack Navigation Compose (type-safe routes) or>",
  "UI State Requirements": "<Screen states, one-time effects (snackbars, navi>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Model UiState and One-Time Effects
  - Define a single immutable data class or sealed interface for UiState with stable types.
  - Handle one-time events (navigation, toast) via state flags or Channel-backed Flow consumed safely.

### Step 2: Implement Lifecycle-Safe ViewModels
  - Combine repository Flows using stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), initial).
  - Inject CoroutineDispatchers via Hilt so IO and Default work can be tested with StandardTestDispatcher.

### Step 3: Build Stateless Compose Screens
  - Split screens into a stateful Route composable and a stateless Screen composable for @Preview.
  - Provide stable keys and contentType in LazyColumn and LazyVerticalGrid items.

### Step 4: Configure Type-Safe Compose Navigation
  - Define @Serializable route objects for Navigation Compose 2.8+.
  - Scope ViewModels to navigation graphs or destinations cleanly without passing Parcelables.

### Step 5: Audit Recomposition and Run Tests
  - Inspect Compose compiler metrics for unstable classes and fix with @Immutable or kotlinx.collections.immutable.
  - Write ViewModel unit tests with Turbine and UI tests with ComposeTestRule.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Always use SharingStarted.WhileSubscribed(5_000) for StateFlow in ViewModels to survive configuration changes.
- Every LazyColumn items() call must specify a deterministic, unique key lambda.
- Never pass a ViewModel instance down to child reusable Composables; pass state slices and callbacks.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Collecting StateFlow with collectAsState() instead of collectAsStateWithLifecycle(), wasting background resources.
- [!] Using standard Kotlin List<T> in UiState without Compose strong-skipping or immutable wrappers, causing full recompositions.
- [!] Launching coroutines in init{} without structured error handling or SavedStateHandle support.

### Verification Checklist
- [ ] Stateless Compose UI components with @Preview coverage and stable LazyColumn keys.
- [ ] ViewModel with StateFlow, WhileSubscribed(5000), and injected dispatchers.
- [ ] Type-safe Navigation Compose graph and Hilt module wiring.
- [ ] Passing ViewModel Turbine tests and Compose UI test suite.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/mob-kotlin-jetpack-compose.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\mob-kotlin-jetpack-compose` (Windows) or `~/.gemini/config/plugins/mob-kotlin-jetpack-compose` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/mob-kotlin-jetpack-compose/` into `.agents/skills/mob-kotlin-jetpack-compose` or `.claude/skills/mob-kotlin-jetpack-compose`.

### Repository Layout / Cấu trúc tệp
```text
mob-kotlin-jetpack-compose/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/mob-kotlin-jetpack-compose/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
