# GetX TODO

A feature-rich TODO application built with Flutter and GetX state management.

## Features

- Create, read, update, and delete TODO items
- GetX state management for reactive UI updates
- Clean architecture with separation of concerns
- Cross-platform support (Android, iOS, Web, Windows, Linux, macOS)
- Dark theme UI

## Screenshots

### Home Screen
![TODO Home](.doc/todo_home.png)

### TODO with Data
![TODO with Data](.doc/todo_with_data.png)

## Project Structure

```
lib/
├── main.dart                    # Application entry point
├── controller/
│   └── todo_controller.dart    # GetX Controller for TODO logic
├── models/
│   └── todo.dart               # TODO data model
└── views/
    └── todo_screen.dart        # Main TODO screen UI
```

## Getting Started

### Prerequisites

- Flutter SDK (version 3.10.4 or higher)
- Dart SDK
- A code editor (VS Code, Android Studio, or similar)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd getx_todo
   ```

2. Get dependencies:
   ```bash
   flutter pub get
   ```

3. Run the application:
   ```bash
   flutter run
   ```

## Dependencies

- **get: ^4.7.3** - State management and navigation
- **cupertino_icons: ^1.0.8** - iOS-style icons
- **flutter_lints: ^6.0.0** - Lint rules for better code quality

## Key Technologies

- **Flutter** - Cross-platform mobile framework
- **GetX** - Reactive state management and service locator
- **Dark Theme** - Modern dark UI by default

## Building for Different Platforms

- **Android**: `flutter build apk` or `flutter build appbundle`
- **iOS**: `flutter build ios`
- **Web**: `flutter build web`
- **Windows**: `flutter build windows`
- **Linux**: `flutter build linux`
- **macOS**: `flutter build macos`

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [Dart Documentation](https://dart.dev/docs)

## License

This project is licensed under the MIT License - see the LICENSE file for details.
