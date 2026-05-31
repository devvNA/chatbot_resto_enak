# Resto Enak AI Chatbot

## Project Snapshot

- **Type:** Single Flutter mobile app with planned FastAPI backend
- **Stack:** Flutter 3.x (Dart) · Riverpod · Dio · GoRouter · FastAPI · Supabase pgvector · OpenRouter LLM
- **Architecture:** Feature-first Clean Architecture (data / domain / presentation)
- **Purpose:** RAG-powered restaurant chatbot answering customer FAQs from a knowledge base
- **Sub-AGENTS:** See [lib/AGENTS.md](lib/AGENTS.md) for Flutter app conventions

## Root Setup Commands

```bash
# Install dependencies
flutter pub get

# Run on connected device / emulator
flutter run

# Static analysis
flutter analyze

# Run all tests
flutter test

# Build APK (release)
flutter build apk --release
```

## Universal Conventions

- **Language:** Dart (strict typing, no `dynamic` unless unavoidable)
- **State Management:** Riverpod only — no setState for business logic
- **Routing:** GoRouter — define all routes in `lib/app/router.dart`
- **HTTP Client:** Dio — single instance via Riverpod provider
- **Naming:**
  - Files: `snake_case.dart`
  - Classes: `PascalCase`
  - Variables/functions: `camelCase`
  - Private members: prefix `_`
- **Imports:** Relative imports within the same feature; package imports across features
- **Linting:** `flutter_lints` — all rules enforced via `analysis_options.yaml`
- **Commit format:** Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`)

## Security & Secrets

- **NEVER** commit API keys, tokens, or `.env` files
- Store secrets in environment variables or a `.env` file (add to `.gitignore`)
- All API keys (OpenRouter, Supabase) must be server-side only — never embed in Flutter client
- No PII in logs or error messages

## JIT Index

### Directory Structure

| Directory | Purpose | Details |
|-----------|---------|---------|
| `lib/` | Flutter application source | [lib/AGENTS.md](lib/AGENTS.md) |
| `android/` | Android platform config | Gradle build, no manual edits usually |
| `ios/` | iOS platform config | Xcode project, no manual edits usually |

### Quick Find Commands

```bash
# Find a widget class
rg -n "class.*extends.*(StatelessWidget|StatefulWidget)" lib/

# Find a Riverpod provider
rg -n "(final.*Provider|@riverpod)" lib/

# Find Dio API calls
rg -n "dio\.(get|post|put|delete)" lib/

# Find GoRouter routes
rg -n "GoRoute" lib/

# Find all model classes
rg -n "class.*Message|class.*Chat" lib/

# Search by feature
rg -rn "PATTERN" lib/features/chat/
```

### Key Reference Files

- **PRD:** [`PRD.md`](PRD.md) — full product requirements & technical architecture
- **UI Design:** [`design-ui.png`](design-ui.png) — chat page mockups (3 states)
- **Icon Pack:** [`icon-pack.png`](icon-pack.png) — custom icon system & brand guidelines
- **Lint Rules:** [`analysis_options.yaml`](analysis_options.yaml)

## Design System Reference

- **Color palette:** Warm brown (`#5D4037` / `#3E2723`) + cream (`#FFF8F0` / `#EFEBE9`)
- **Accent:** Warm orange-red for food icons, green for status indicators
- **Typography:** Rounded, friendly sans-serif
- **Icons:** Outline style, 2px stroke, rounded corners (see `icon-pack.png`)
- **Chat bubbles:** User = dark brown bg + white text (right); AI = light gray bg + dark text (left)

## Definition of Done

```bash
# All must pass before PR
flutter analyze && flutter test
```

- No analyzer warnings or errors
- All existing tests pass
- New features include widget tests
- UI matches `design-ui.png` mockups
- Code follows Clean Architecture layer boundaries
