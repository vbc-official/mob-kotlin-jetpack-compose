#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="079"
SKILL_SLUG="mob-kotlin-jetpack-compose"
REPO_URL="https://github.com/vbc-official/mob-kotlin-jetpack-compose.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Android SDK Targets" "minSdk, targetSdk, Kotlin version, and Compose BOM version."
  printf '  - %s: %s\n' "DI & Async Stack" "Hilt or Koin setup, Coroutines dispatchers, and Retrofit/Ktor clients."
  printf '  - %s: %s\n' "Navigation Setup" "Jetpack Navigation Compose (type-safe routes) or Voyager/Decompose."
  printf '  - %s: %s\n' "UI State Requirements" "Screen states, one-time effects (snackbars, navigation), and pagination."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Stateless Compose UI components with @Preview coverage and stable LazyColumn keys."
  printf '%s\n' "2. [ ] ViewModel with StateFlow, WhileSubscribed(5000), and injected dispatchers."
  printf '%s\n' "3. [ ] Type-safe Navigation Compose graph and Hilt module wiring."
  printf '%s\n' "4. [ ] Passing ViewModel Turbine tests and Compose UI test suite."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Model UiState and One-Time Effects"
  printf '   - %s\n' "Define a single immutable data class or sealed interface for UiState with stable types."
  printf '   - %s\n' "Handle one-time events (navigation, toast) via state flags or Channel-backed Flow consumed safely."
  printf '%s\n' "2. Implement Lifecycle-Safe ViewModels"
  printf '   - %s\n' "Combine repository Flows using stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), initial)."
  printf '   - %s\n' "Inject CoroutineDispatchers via Hilt so IO and Default work can be tested with StandardTestDispatcher."
  printf '%s\n' "3. Build Stateless Compose Screens"
  printf '   - %s\n' "Split screens into a stateful Route composable and a stateless Screen composable for @Preview."
  printf '   - %s\n' "Provide stable keys and contentType in LazyColumn and LazyVerticalGrid items."
  printf '%s\n' "4. Configure Type-Safe Compose Navigation"
  printf '   - %s\n' "Define @Serializable route objects for Navigation Compose 2.8+."
  printf '   - %s\n' "Scope ViewModels to navigation graphs or destinations cleanly without passing Parcelables."
  printf '%s\n' "5. Audit Recomposition and Run Tests"
  printf '   - %s\n' "Inspect Compose compiler metrics for unstable classes and fix with @Immutable or kotlinx.collections.immutable."
  printf '   - %s\n' "Write ViewModel unit tests with Turbine and UI tests with ComposeTestRule."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Always use SharingStarted.WhileSubscribed(5_000) for StateFlow in ViewModels to survive configuration changes."
  printf '  * %s\n' "Every LazyColumn items() call must specify a deterministic, unique key lambda."
  printf '  * %s\n' "Never pass a ViewModel instance down to child reusable Composables; pass state slices and callbacks."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
