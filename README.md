# BankingApp

A simplified retail banking iOS application built with SwiftUI for the assessment requirements.

## Features

- Launch/splash experience with a banking logo and immediate transition when app dependencies are ready.
- Mock login validation using:
  - Username: `testuser`
  - Password: `Password123`
- Account Summary home screen with:
  - Customer name, username, and email from JSONPlaceholder.
  - Three locally mocked accounts with masked numbers and GBP balances.
  - Loading, retry, and pull-to-refresh states.
  - Tappable account cards with account detail screens.
- Authenticated bottom tabs for Home, Payments, Cards, and Profile.
- Logout clears the in-memory mock session and returns to the login screen.
- System appearance support, including light and dark mode through semantic SwiftUI colors.
- Accessible field labels, identifiers, account summaries, detail labels, and Dynamic Type-friendly text styles.
- XCTest UI coverage for login and authenticated navigation.

## Architecture and technology

- Swift and SwiftUI.
- Clean Architecture with explicit boundaries:
  - Presentation: SwiftUI views and `@Observable` MVVM view models.
  - Domain: `FetchCustomerUseCase` protocol and application use-case behavior.
  - Data: `CustomerRepository` protocol and `URLSession` implementation.
  - Composition root: `AppContainer` wires concrete dependencies at launch.
- Main-actor-isolated state models with initializer-based dependency injection.
- `URLSession` with async/await for networking.
- JSONPlaceholder endpoint: https://jsonplaceholder.typicode.com/users
- XCTest unit tests with fake repositories and use cases; tests never depend on the live API.

The authenticated tab view owns one shared `HomeViewModel`, so switching tabs does not trigger unnecessary customer requests. A failed request remains visible until the user retries or pulls to refresh.

## Build and run

1. Open `BankingApp.xcodeproj` in Xcode.
2. Select the `BankingApp` scheme and an iOS Simulator or device.
3. Build and run with **Product > Run**.
4. Sign in with the demo credentials above.

Run tests with **Product > Test**.

## Limitations

This is a demonstration app, not a production banking system. Authentication is local and mock-only, passwords are not persisted, account data is local mock data, and the public API is used only for customer display data. Payments, cards, and real account actions are placeholders.
