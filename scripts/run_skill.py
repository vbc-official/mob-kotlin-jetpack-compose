#!/usr/bin/env python3
"""Python runner and input validator for mob-kotlin-jetpack-compose."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "079",
  "slug": "mob-kotlin-jetpack-compose",
  "title": "Modern Android UI with Kotlin, Jetpack Compose, and StateFlow",
  "description": "Architects modern Android interfaces with Jetpack Compose, Unidirectional Data Flow, Hilt dependency injection, and lifecycle-aware StateFlow collection.",
  "category": "Mobile, Desktop & Extensions",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Android SDK Targets",
      "detail": "minSdk, targetSdk, Kotlin version, and Compose BOM version."
    },
    {
      "field": "DI & Async Stack",
      "detail": "Hilt or Koin setup, Coroutines dispatchers, and Retrofit/Ktor clients."
    },
    {
      "field": "Navigation Setup",
      "detail": "Jetpack Navigation Compose (type-safe routes) or Voyager/Decompose."
    },
    {
      "field": "UI State Requirements",
      "detail": "Screen states, one-time effects (snackbars, navigation), and pagination."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Model UiState and One-Time Effects",
      "actions": [
        "Define a single immutable data class or sealed interface for UiState with stable types.",
        "Handle one-time events (navigation, toast) via state flags or Channel-backed Flow consumed safely."
      ]
    },
    {
      "stepTitle": "Implement Lifecycle-Safe ViewModels",
      "actions": [
        "Combine repository Flows using stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), initial).",
        "Inject CoroutineDispatchers via Hilt so IO and Default work can be tested with StandardTestDispatcher."
      ]
    },
    {
      "stepTitle": "Build Stateless Compose Screens",
      "actions": [
        "Split screens into a stateful Route composable and a stateless Screen composable for @Preview.",
        "Provide stable keys and contentType in LazyColumn and LazyVerticalGrid items."
      ]
    },
    {
      "stepTitle": "Configure Type-Safe Compose Navigation",
      "actions": [
        "Define @Serializable route objects for Navigation Compose 2.8+.",
        "Scope ViewModels to navigation graphs or destinations cleanly without passing Parcelables."
      ]
    },
    {
      "stepTitle": "Audit Recomposition and Run Tests",
      "actions": [
        "Inspect Compose compiler metrics for unstable classes and fix with @Immutable or kotlinx.collections.immutable.",
        "Write ViewModel unit tests with Turbine and UI tests with ComposeTestRule."
      ]
    }
  ],
  "rules": [
    "Always use SharingStarted.WhileSubscribed(5_000) for StateFlow in ViewModels to survive configuration changes.",
    "Every LazyColumn items() call must specify a deterministic, unique key lambda.",
    "Never pass a ViewModel instance down to child reusable Composables; pass state slices and callbacks."
  ],
  "pitfalls": [
    "Collecting StateFlow with collectAsState() instead of collectAsStateWithLifecycle(), wasting background resources.",
    "Using standard Kotlin List<T> in UiState without Compose strong-skipping or immutable wrappers, causing full recompositions.",
    "Launching coroutines in init{} without structured error handling or SavedStateHandle support."
  ],
  "checklist": [
    "Stateless Compose UI components with @Preview coverage and stable LazyColumn keys.",
    "ViewModel with StateFlow, WhileSubscribed(5000), and injected dispatchers.",
    "Type-safe Navigation Compose graph and Hilt module wiring.",
    "Passing ViewModel Turbine tests and Compose UI test suite."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
