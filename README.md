# Tymko

A Flutter calendar and task management application.

## Features

- **Home Tab**: Dashboard view
- **Schedule Tab**: Interactive calendar with task management
  - Scrollable multi-month calendar view
  - Add tasks with start and end times
  - Visual indicators for days with tasks
  - Today's date highlighted in red
- **Profile Tab**: User profile section

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / Xcode (for mobile development)

### Installation

1. Clone this repository or navigate to the project directory:
   ```bash
   cd d:\tymko
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the application:
   ```bash
   flutter run
   ```

## Dependencies

- `google_fonts`: Custom fonts from Google Fonts
- `table_calendar`: Calendar widget functionality
- `intl`: Internationalization and date formatting

## Project Structure

```
tymko/
├── lib/
│   └── main.dart          # Main application code
├── android/               # Android-specific files
├── ios/                   # iOS-specific files
├── test/                  # Test files
└── pubspec.yaml          # Project dependencies
```

## Usage

1. **Navigate** between tabs using the bottom navigation bar
2. **Add Tasks**: Tap on any date in the Schedule tab to create a new task
3. **View Tasks**: Tasks for the selected day appear at the bottom of the screen

## License

This project is created for educational purposes.
