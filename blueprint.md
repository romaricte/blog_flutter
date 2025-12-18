
# Blueprint: Flutter Clean Architecture

This document outlines the architecture, style, design, and features of the Flutter application.

## 1. Architecture Overview

The project follows the principles of **Clean Architecture** combined with a **Feature-First** folder structure. This approach separates concerns, improves scalability, and enhances testability.

Each feature is divided into three distinct layers:

-   **Presentation**: Contains the UI (Widgets, Pages) and the state management logic (BLoCs/Cubits) for that feature.
-   **Domain**: (Not yet implemented) This layer will contain the core business logic, entities, and use cases. It is independent of any other layer.
-   **Data**: (Not yet implemented) This layer will be responsible for data retrieval and storage, including repositories and data sources (APIs, local database).

### Folder Structure

```
lib/
├── core/
│   ├── config/
│   │   ├── app_router.dart   # GoRouter configuration
│   │   └── app_theme.dart    # ThemeData for light/dark modes
│   └── theme/
│       └── theme_cubit.dart # State management for theme
│
├── features/
│   ├── <feature_name>/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── bloc/      # BLoCs/Cubits for the feature
│   │       ├── pages/      # Screen widgets
│   │       └── widgets/    # Reusable widgets for the feature
│   │
│   └── home/
│       └── presentation/
│           ├── pages/
│           │   └── home_page.dart
│           └── widgets/
│
├── main.dart                 # App entry point
└── ...
```

## 2. Style and Design

-   **Theming**: The app uses Material 3 (`useMaterial3: true`). A centralized `AppTheme` class in `core/config/app_theme.dart` defines the `ThemeData` for both light and dark modes.
-   **Color Scheme**: A `ColorScheme.fromSeed` is used with a primary seed color to generate a harmonious color palette.
-   **Typography**: The `google_fonts` package will be used for custom, modern typography to enhance the visual hierarchy.
-   **State Management**: `flutter_bloc` is used for state management. A `ThemeCubit` manages the app's theme (light/dark).

## 3. Features

### Current Features

-   **Routing**: Implemented using the `go_router` package for declarative, URL-based navigation.
-   **Theme Toggle**: A toggle in the `HomePage` allows users to switch between light and dark themes.
-   **Navigation**:
    -   `/`: The home screen.
    -   `/details`: A details screen accessible from the home screen.

## 4. Current Refactoring Plan

-   **Goal**: Transition from a single-file structure to a professional Clean Architecture using `flutter_bloc`.
-   **Steps**:
    1.  **Add Dependencies**: Add `flutter_bloc` and `google_fonts`.
    2.  **Create Core Structure**:
        -   Create `core/config/app_router.dart` for routing.
        -   Create `core/config/app_theme.dart` for theming.
        -   Create `core/theme/theme_cubit.dart` for theme state.
    3.  **Create Feature Structure**:
        -   Create `features/home/presentation/pages/home_page.dart`.
        -   Create `features/detail/presentation/pages/detail_page.dart`.
    4.  **Refactor `main.dart`**: Strip UI code from `main.dart`, leaving only initialization logic and the root `MaterialApp.router` wrapped in a `BlocProvider`.
    5.  **Implement Theme**: Populate `app_theme.dart` and `theme_cubit.dart` and connect them in `main.dart`.
    6.  **Implement Routing**: Move `GoRouter` configuration into `app_router.dart`.
    7.  **Relocate UI**: Move the `MyHomePage` widget to `home_page.dart` and `DetailsScreen` to `detail_page.dart`, adapting them to the new BLoC structure.

