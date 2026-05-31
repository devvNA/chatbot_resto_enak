# Flutter App — `lib/`

## Package Identity

Main Flutter application source for the Resto Enak AI Chatbot. Implements a RAG-powered chat interface using Clean Architecture with Riverpod state management.

## Setup & Run

```bash
# Install dependencies
flutter pub get

# Run dev (hot reload enabled)
flutter run

# Run on specific device
flutter run -d <device_id>

# Analyze code
flutter analyze

# Run tests
flutter test

# Run single test file
flutter test test/features/chat/presentation/chat_page_test.dart
```

## Architecture — Clean Architecture (Feature-First)

```
lib/
├── app/                          # App-level config
│   ├── app.dart                  # MaterialApp + theme + router
│   └── router.dart               # GoRouter route definitions
├── core/                         # Shared foundations
│   ├── constants/                # App-wide constants (colors, strings, sizes)
│   │   ├── app_colors.dart       # Warm brown/cream palette
│   │   ├── app_strings.dart      # UI text constants
│   │   └── app_sizes.dart        # Spacing & sizing tokens
│   ├── theme/                    # ThemeData & text styles
│   │   └── app_theme.dart
│   └── widgets/                  # Shared reusable widgets
├── features/                     # Feature modules (each self-contained)
│   └── chat/
│       ├── data/                 # Repository implementations, API data sources
│       │   ├── datasources/      # Remote (Dio) & local data sources
│       │   ├── models/           # DTO / JSON serializable models
│       │   └── repositories/     # Repository implementations
│       ├── domain/               # Business logic (pure Dart, no Flutter imports)
│       │   ├── entities/         # Core entities (Message, ChatSession)
│       │   └── repositories/     # Abstract repository interfaces
│       ├── presentation/         # UI layer
│       │   ├── pages/            # Full-screen pages (ChatPage)
│       │   └── widgets/          # Feature-specific widgets (ChatBubble, TypingIndicator)
│       └── providers/            # Riverpod providers & notifiers
│           ├── chat_provider.dart
│           └── chat_state.dart
├── shared/                       # Cross-feature utilities
│   └── utils/
└── main.dart                     # Entry point — runApp + ProviderScope
```

## Patterns & Conventions

### Layer Rules (STRICT)

- **domain/** → Pure Dart only. NO Flutter imports. NO Dio/HTTP. Defines entities and abstract repository interfaces.
- **data/** → Implements domain repositories. Contains Dio calls, JSON parsing, DTOs. Depends on domain.
- **presentation/** → Widgets & pages. Reads state from providers. NEVER calls Dio directly.
- **providers/** → Riverpod providers bridging domain ↔ presentation. Contains `StateNotifier` / `AsyncNotifier`.

### Riverpod Patterns

```dart
// DO: Use code-generation style or typed providers
final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  return ChatNotifier(ref.read(chatRepositoryProvider));
});

// DO: Separate state class
class ChatState {
  final List<Message> messages;
  final bool isTyping;
  // ...
}

// DON'T: Put business logic in widgets
// DON'T: Use setState for anything beyond ephemeral UI state (animations, form focus)
```

### Dio / API Patterns

```dart
// DO: Single Dio instance via provider
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(baseUrl: AppConstants.apiBaseUrl));
  return dio;
});

// DO: Repository wraps Dio, returns domain entities
// DON'T: Call dio directly from widgets or providers
```

### Widget Patterns

```dart
// DO: Prefer StatelessWidget + ConsumerWidget (Riverpod)
class ChatPage extends ConsumerWidget { ... }

// DO: Extract reusable widgets into separate files
// DO: Use const constructors wherever possible
// DON'T: Build massive build() methods — extract sub-widgets
```

### File Naming

| Type | Convention | Example |
|------|-----------|---------|
| Page | `*_page.dart` | `chat_page.dart` |
| Widget | `*_widget.dart` or descriptive | `chat_bubble.dart`, `typing_indicator.dart` |
| Provider | `*_provider.dart` | `chat_provider.dart` |
| State | `*_state.dart` | `chat_state.dart` |
| Model (DTO) | `*_model.dart` | `message_model.dart` |
| Entity | descriptive | `message.dart` |
| Repository | `*_repository.dart` | `chat_repository.dart` |
| Data source | `*_datasource.dart` | `chat_remote_datasource.dart` |

## Key Files

| File | Purpose |
|------|---------|
| `main.dart` | App entry point, wraps in `ProviderScope` |
| `app/app.dart` | `MaterialApp.router` with theme & GoRouter |
| `app/router.dart` | All route definitions |
| `core/constants/app_colors.dart` | Color palette matching design system |
| `core/theme/app_theme.dart` | ThemeData for light/dark modes |
| `features/chat/presentation/pages/chat_page.dart` | Main chat screen |
| `features/chat/presentation/widgets/chat_bubble.dart` | User & AI message bubbles |
| `features/chat/presentation/widgets/typing_indicator.dart` | "Sedang mengetik..." animation |
| `features/chat/providers/chat_provider.dart` | Chat state management |
| `features/chat/data/datasources/chat_remote_datasource.dart` | Dio calls to FastAPI `/chat` |
| `features/chat/domain/entities/message.dart` | Core Message entity |

## JIT Index Hints

```bash
# Find all pages
rg -n "class.*Page.*extends" lib/features/

# Find all providers
rg -n "final.*Provider" lib/features/**/providers/

# Find all entities
rg -n "class " lib/features/**/domain/entities/

# Find all repository interfaces
rg -n "abstract class.*Repository" lib/features/**/domain/

# Find all widgets in chat feature
rg -n "class.*Widget.*extends" lib/features/chat/presentation/widgets/

# Find color constants
rg -n "Color\(" lib/core/constants/app_colors.dart
```

## Common Gotchas

- **Riverpod ProviderScope** must wrap the root `MaterialApp` in `main.dart` — missing it causes runtime errors
- **GoRouter** needs `MaterialApp.router()` constructor, not `MaterialApp()` with `home:`
- **Dio baseUrl** must NOT have trailing slash — `https://api.example.com/v1` not `https://api.example.com/v1/`
- **Domain layer** must have ZERO Flutter imports — if you need `Color` or `Widget`, it belongs in presentation
- **Chat UI** must match the warm brown/cream design in `design-ui.png` — reference `core/constants/app_colors.dart`

## Pre-PR Checks

```bash
flutter analyze && flutter test
```
