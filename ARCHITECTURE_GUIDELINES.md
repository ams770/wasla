# Architecture & Code Quality Guidelines

This document outlines the strict architectural and design patterns that must be adhered to in **all future tasks and features**. Any deviation is considered a breaking change.

---

## 1. ARCHITECTURAL LAYER DIVISION

Never break or compromise the app's clean directory architecture:

```
lib/
├── core/                   # Global configuration & centralized app assets
│   ├── constants/          # Static paths, constants, and strings
│   ├── di/                 # Dependency injection registration
│   ├── router/             # GoRouter navigation paths & route definition
│   ├── theme/              # Centralized visual style sheets (colors, sizes, themes)
│   └── utils/              # Pure utility helpers (date formatting, crypto, etc.)
│
├── shared/                 # Fully reusable, decoupled cross-feature components
│   ├── extensions/         # Context, string, or number utility extensions
│   ├── models/             # Cross-feature domain models (e.g., CharacterModel)
│   ├── services/           # Shared app services (e.g., CharacterLookupService,
│   │                       #   local storage, share service)
│   └── widgets/            # Generic custom UI components (buttons, text fields,
│                           #   CharacterAvatar, CharacterSelector, etc.)
│
└── features/               # Feature-specific modules
    └── [feature_name]/     # Partitioned by clean architecture layers
        ├── data/           # Serialization models, datasources, repository implementations
        ├── domain/         # Entities, repository interfaces, usecases, helpers
        └── presentation/   # Cubits, screens, and feature-specific layout widgets
```

> **Cross-feature models & services** (e.g., `CharacterModel`, `CharacterLookupService`)
> **must** live in `lib/shared/models/` and `lib/shared/services/` respectively.
> Feature-specific files may re-export them via stub files to preserve backward-compatible imports.

---

## 2. STRICT COMPONENT FILE SEPARATION

Never place multiple component or widget classes inside a single file.
- **Rule**: Every distinct widget, widget class, or state helper must reside in its own dedicated Dart file.
- **Allowed Exception**: Small private helper widgets (prefixed with `_`) that are purely presentation layout elements for the parent widget and have no external reuse value.
- **Organization**: Feature presentation widgets belong under `lib/features/[feature_name]/presentation/widgets/`. Shared generic widgets belong under `lib/shared/widgets/`.

---

## 3. CALLBACK-DRIVEN COMPONENT DESIGN

Shared components and nested feature widgets must remain pure, decoupled, and stateless wherever possible:
- **No Direct State Mutation**: Inner/child widgets must **never** reference Cubits, Blocs, or service locators directly to mutate state inside their body.
- **Action Propagation**: Always delegate user interactions (taps, inputs, selections) upwards to the parent container or page controller using clear callbacks (`VoidCallback`, `ValueChanged<T>`, etc.).
- **Example**:
  ```dart
  // CORRECT: Decoupled design with callbacks
  class MessageInputBar extends StatelessWidget {
    final ValueChanged<String> onSend;
    const MessageInputBar({super.key, required this.onSend});
    
    // Trigger callback when interaction occurs
    void _submit(String value) => onSend(value);
  }
  
  // INCORRECT: Direct coupling inside child component
  class MessageInputBar extends StatelessWidget {
    void _submit(BuildContext context, String value) {
      // Direct Cubit invocation breaks testability and reuse
      context.read<ChatCubit>().sendMessage(value); 
    }
  }
  ```

---

## 4. PROPER USE OF `lib/shared`

All generic utilities and standard visual widgets must be centralized in the shared directory to prevent duplication:
- **Common Widgets**: `AppButton`, `AppTextField`, `LoadingOverlay`, `CharacterAvatar`, and `CharacterSelector` are located in `lib/shared/widgets/` and must be imported and reused across screens instead of redefining them.
- **Cross-Feature Models**: Domain models used by more than one feature (e.g., `CharacterModel`) must be placed in `lib/shared/models/`.
- **Cross-Feature Services**: Services used by more than one feature (e.g., `CharacterLookupService`) must be placed in `lib/shared/services/`.
- **Extensions**: Custom extensions (e.g., `BuildContext` styling helpers) must go into `lib/shared/extensions/`.
- **Services**: Shared infrastructural operations like local storage and system sharing services must be placed in `lib/shared/services/`.

---

## 5. CENTRALIZED CONSTANTS (`lib/core/constants` & `lib/core/theme`)

Never hardcode or repeat **any** literal value (strings, numbers, colors, sizes, paths) in screens or widgets. Every value must come from a centralized constant file.

### 5a. String Literals — `app_strings.dart`
- **All** user-visible text must be declared in `lib/core/constants/app_strings.dart`.
- Strings that are **localized** must use `.tr()` and must have corresponding keys in every translation file under `assets/translations/`.
- Static non-localized strings (e.g., app name) may be `const String`.
- **Never** write a raw string literal directly in a widget — always reference `AppStrings.*`.

### 5b. Sizes, Spacing & Radii — `app_sizes.dart`
- All padding, margin, border-radius, icon sizes, avatar sizes, font sizes, and component dimensions must be declared as `static const double` tokens in `lib/core/theme/app_sizes.dart`.
- Typography weights and sizes belong in the `AppTypography` class inside the same file.
- **Never** write a raw `double` literal in a widget (e.g., `EdgeInsets.all(16)` → use `AppSizes.lg`).

### 5c. Colors — `app_colors.dart` & Theme Extensions
- **Never** write a raw `Color(0xFF...)` literal directly in a widget or service file.
- Static palette colors must be declared in `lib/core/theme/app_colors.dart` inside `AppColors`.
- In widgets, always access colors through the semantic theme extension:
  ```dart
  // CORRECT
  final colors = context.colors; // AppColorScheme extension
  Container(color: colors.primary)
  
  // INCORRECT
  Container(color: Color(0xFF4094FF))
  ```
- The only allowed exception is within `app_colors.dart` and `app_theme.dart` themselves where the palette is defined.

### 5d. Firestore & API Paths — `firestore_paths.dart`
- Declare all database collection names and document path patterns inside `lib/core/constants/firestore_paths.dart`.

### 5e. Numerical App Constants — `app_constants.dart`
- Timeouts, OTP lengths, pagination sizes, and other non-visual numeric constants belong in `lib/core/constants/app_constants.dart`.

---

## 6. FULL LOCALIZATION REQUIREMENT

The app is **completely localized**. Every user-visible string must support all app languages.

- Translation files live under `assets/translations/` (e.g., `en-US.json`, `ar-SA.json`).
- When adding a new string to `AppStrings`, **always** add the corresponding key to **every** translation file simultaneously.
- Use `easy_localization`'s `.tr()` method for all dynamic strings.
- Keys follow the `feature.section.key` dot-notation convention (e.g., `home.currently_active`).
- **Never** ship a feature with a translation key missing from any locale file.

---

## 7. ASSET & LOOKUP DATA RULES

### 7a. Character Lookup — `assets/lookup/lookup.json`
- All character definitions (ID, name, color hex, asset path) are declared in `assets/lookup/lookup.json`.
- Character assets live under `assets/characters/` and paths in the JSON must match exactly.
- Loading and caching this file is the sole responsibility of `CharacterLookupService` (`lib/shared/services/`).
- **Never** hardcode a character color, name, or asset path outside of `lookup.json`.

### 7b. General Assets
- Images and icons must be declared in `pubspec.yaml` under `flutter.assets`.
- Asset paths must never be hardcoded in widgets — reference them through a constant or a service.

---

## 8. THEME-DRIVEN DECORATION

All visual decoration (backgrounds, borders, shadows, gradients) must be expressed through theme tokens — never through ad-hoc inline styles.

- **Backgrounds**: Use `colors.scaffoldBackground`, `colors.surface`, or `colors.primarySubtle` from `AppColorScheme`.
- **Borders**: Use `colors.border` or `colors.primary` for highlighted borders; width from `AppSizes.*`.
- **Shadows**: Define reusable shadow lists in `AppTheme` (e.g., `AppTheme.cardShadow`) and reference them by name.
- **Border Radii**: Always use `AppSizes.radiusCard`, `AppSizes.radiusButton`, etc. — never a raw radius literal.
- **Elevation / Blur**: Use tokens from `AppSizes` for blur radii and opacity values.
- When a component needs a decoration not yet covered by a theme token, **add the token first** to the appropriate constants file, then use it.

