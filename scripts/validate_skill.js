#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
