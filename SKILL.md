---
name: mob-kotlin-jetpack-compose
description: >-
  Use when: Building new Android screens or migrating XML Views to Jetpack Compose. Architects modern Android interfaces with Jetpack Compose, Unidirectional Data Flow, Hilt dependency injection, and lifecycle-aware StateFlow collection. Produces: Stateless Compose UI components with @Preview coverage and stable LazyColumn keys. | Kích hoạt khi cần: Giao diện Android Hiện đại với Kotlin, Jetpack Compose và StateFlow - Kiến trúc giao diện Android hiện đại bằng Jetpack Compose, luồng dữ liệu một chiều Unidirectional Data Flow, Hilt dependency injection và thu thập StateFlow theo vòng đời..
---

# Modern Android UI with Kotlin, Jetpack Compose, and StateFlow (Giao diện Android Hiện đại với Kotlin, Jetpack Compose và StateFlow)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Mobile, Desktop & Extensions | **Repository:** `vbc-official/mob-kotlin-jetpack-compose`
> **VI Summary:** Kiến trúc giao diện Android hiện đại bằng Jetpack Compose, luồng dữ liệu một chiều Unidirectional Data Flow, Hilt dependency injection và thu thập StateFlow theo vòng đời.

## 1. When to Use / Khi nào kích hoạt
- Building new Android screens or migrating XML Views to Jetpack Compose.
- Implementing ViewModel state management with StateFlow and SharedFlow.
- Eliminating excessive Compose recompositions and janky LazyColumn scrolling.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Follow Unidirectional Data Flow: ViewModel exposes an immutable StateFlow<UiState> and accepts typed UiEvent actions.
- Collect flows in Compose using collectAsStateWithLifecycle() to stop upstream work in background.
- Keep Composables stateless by hoisting state and passing lambdas for user actions.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Android SDK Targets** | minSdk, targetSdk, Kotlin version, and Compose BOM version. |
| **DI & Async Stack** | Hilt or Koin setup, Coroutines dispatchers, and Retrofit/Ktor clients. |
| **Navigation Setup** | Jetpack Navigation Compose (type-safe routes) or Voyager/Decompose. |
| **UI State Requirements** | Screen states, one-time effects (snackbars, navigation), and pagination. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Always use SharingStarted.WhileSubscribed(5_000) for StateFlow in ViewModels to survive configuration changes.
- Every LazyColumn items() call must specify a deterministic, unique key lambda.
- Never pass a ViewModel instance down to child reusable Composables; pass state slices and callbacks.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Collecting StateFlow with collectAsState() instead of collectAsStateWithLifecycle(), wasting background resources.
- [!] Using standard Kotlin List<T> in UiState without Compose strong-skipping or immutable wrappers, causing full recompositions.
- [!] Launching coroutines in init{} without structured error handling or SavedStateHandle support.

### Verification Checklist
- [ ] Stateless Compose UI components with @Preview coverage and stable LazyColumn keys.
- [ ] ViewModel with StateFlow, WhileSubscribed(5000), and injected dispatchers.
- [ ] Type-safe Navigation Compose graph and Hilt module wiring.
- [ ] Passing ViewModel Turbine tests and Compose UI test suite.
