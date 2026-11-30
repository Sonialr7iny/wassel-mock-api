# Wassel - Order Tracker

An Arabic-first Flutter application that allows customers to track their orders, view order details, and access previously fetched data when an internet connection is unavailable.

Developed as a mobile development practical assessment for Evan Code.

## Features

- Order list with order ID, date, total amount, and status.
- Detailed order information, including purchased items and delivery address.
- Visual order tracking timeline.
- Pull-to-refresh functionality.
- Remote data fetching using a hosted JSON file.
- Offline caching with a stale-data indicator.
- Last successful update timestamp.
- Loading, error, and empty states.
- Arabic interface with RTL support.
- Automatic recovery when remote data becomes available again.

## Screenshots

| Orders List | Order Details | Offline Mode | Error State |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/img.png" width="200"/> | <img src="screenshots/img_2.png" width="200"/> | <img src="screenshots/img_1.png" width="200"/> | <img src="screenshots/img_3.png" width="200"/> |

## Tech Stack

| Technology | Purpose |
|---|---|
| Flutter & Dart | Application development |
| Flutter Bloc (Cubit) | State management |
| Dio | Remote data fetching |
| SharedPreferences | Local data caching |
| GetIt | Dependency injection |
| Equatable | State equality |
| Intl | Date and number formatting |
| Timeline Tile | Order tracking timeline |

## Architecture

The project follows a feature-based Clean Architecture approach, separating data, domain, and presentation layers to improve maintainability and separation of concerns.

### Project Structure

```
lib/
├── core/
│   ├── dependency_injection/
│   │   └── di.dart
│   ├── navigation/
│   │   ├── app_router.dart
│   │   └── app_routes.dart
│   └── networking/
│       ├── api_constants.dart
│       └── dio_client.dart
│
├── features/
│   └── order_tracker/
│       ├── data/
│       │   ├── data_source/
│       │   │   ├── order_local_data_source.dart
│       │   │   └── order_remote_data_source.dart
│       │   ├── models/
│       │   │   ├── order_item_model.dart
│       │   │   ├── order_model.dart
│       │   │   └── timeline_model.dart
│       │   └── repositories/
│       │       └── order_repository_impl.dart
│       │
│       ├── domain/
│       │   ├── entities/
│       │   │   ├── item_entity.dart
│       │   │   ├── orders_result.dart
│       │   │   ├── order_entity.dart
│       │   │   ├── order_status.dart
│       │   │   └── timeline_entity.dart
│       │   └── repositories/
│       │       └── order_repository.dart
│       │
│       └── presentation/
│           ├── logic/
│           │   ├── order_cubit.dart
│           │   └── order_state.dart
│           ├── screens/
│           │   ├── order_detail_screen.dart
│           │   └── order_tracker_screen.dart
│           └── widgets/
│               ├── order_address_card.dart
│               ├── order_card.dart
│               ├── order_header_card.dart
│               ├── order_info.dart
│               ├── order_item_card.dart
│               ├── order_status_badge.dart
│               ├── order_timeline.dart
│               └── order_timeline_tile.dart
│
└── main.dart
```

### Layer Responsibilities

| Layer | Responsibility |
|---|---|
| Core | Dependency injection, networking configuration, and navigation. |
| Data | Remote data fetching, local caching, JSON serialization, and repository implementation. |
| Domain | Business entities, order status definitions, and repository contracts. |
| Presentation | Screens, reusable widgets, user interactions, and Cubit state management. |


### Application Data Flow

```mermaid
flowchart TD
    UI[Screens and Widgets] --> C[Order Cubit]
    C --> R[Order Repository Contract]
    R -.-> RI[Order Repository Implementation]
    RI --> RD[Remote Data Source]
    RI --> LD[Local Data Source]
    RD --> API[GitHub Hosted JSON]
    LD --> SP[SharedPreferences]
```


### Design Decisions

- Feature-based organization: Keeps related functionality within a dedicated feature module.
- Repository Pattern: Abstracts remote and local data access from the presentation layer.
- Dependency Injection: Uses GetIt to manage dependencies and reduce coupling.
- Cubit: Provides predictable and explicit state transitions.
- Reusable Widgets: Separates UI components to improve readability and maintainability.
- Remote-first caching: Prioritizes fresh data while providing a local fallback when remote fetching fails.
`

## Offline Caching Strategy

The application implements a remote-first strategy with a local cache fallback using SharedPreferences.

- Orders are initially fetched from the remote JSON source using Dio.
- Successfully fetched orders are serialized and stored locally as JSON, together with an update timestamp.
- If remote fetching or JSON parsing fails, the repository retrieves the last cached orders.
- Cached data is displayed with a stale-data warning and the last update timestamp.
- If no cached data is available, an error state is displayed.
- When a subsequent remote request succeeds, the cache is updated and the stale-data warning is removed.
- A cache write failure does not prevent successfully fetched remote data from being displayed.

flowchart TD
    A[Request Orders] --> B[Fetch Remote Data]
    B --> C{Request Successful?}
    C -->|Yes| D[Attempt Cache Update]
    D --> E[Display Fresh Orders]
    C -->|No| F[Read Local Cache]
    F --> G{Cache Available?}
    G -->|Yes| H[Display Cached Orders]
    H --> I[Show Stale Data Warning]
    G -->|No| J[Display Error State]

## Validation

The following scenarios were manually verified:

- Successful remote data fetching.
- Navigation between the order list and details screens.
- Displaying cached orders after disconnecting from the internet.
- Displaying a stale-data warning.
- Recovering after restoring the connection.
- Fetching updated orders from the remote JSON source.
- Falling back to cached data when the remote JSON response is invalid.

Static analysis was completed successfully:
```
flutter analyze
No issues found!
```

## Getting Started

### Prerequisites

- Flutter SDK
- Android SDK
- Android emulator or physical device

### Installation

git clone https://github.com/Sonialr7iny/wassel-mock-api.git
cd wassel-mock-api
flutter pub get
flutter run
An internet connection is required for the initial successful data fetch. Previously cached orders remain accessible when the remote data source is unavailable.

## Scope

This application focuses on the requested order tracking functionality.

Authentication, payments, live GPS tracking, and push notifications are outside the current scope.

## AI Assistance Disclosure

AI tools were used during development for technical guidance, implementation assistance, architecture discussions, debugging, code review, and documentation.

The application was implemented, integrated, and manually tested by the developer.

## Developer

Sonia Al-Ra'ini

Flutter Developer | Computer Science & Cybersecurity

- GitHub: https://github.com/Sonialr7iny
- LinkedIn: https://www.linkedin.com/in/sonia-alr7ini
