# Exercise 3 – Flutter Calculator App

A responsive calculator application developed using Flutter and Dart for Exercise 3 at Instituto Politécnico de Bragança (ESTiG).

## Developer Information

- **Author:** Aye Khine Lwin
- **Student Number:** a70733
- **Institution:** Instituto Politécnico de Bragança (IPB)
- **Assignment:** Exercise 3 – Flutter
- **Completion Date:** 5 December 2026

## Features

### Standard Functionalities

- Addition (+)
- Subtraction (-)
- Multiplication (x)
- Division (/)
- Percentage (%)
- All Clear (AC)
- Delete
- Division-by-zero error handling
- Responsive interface

### Additional Functionalities

- Decimal input validation
- Positive and negative sign toggle
- Square root
- Negative square root validation
- Square calculation
- Exponentiation
- Memory Store (MS)
- Memory Recall (MR)
- Memory Clear (MC)
- Memory status indicator
- Recovery from invalid calculations

### UI/UX Improvements

- Modern dark-themed interface
- Color-coded calculator buttons
- Responsive keypad layout
- Dedicated scientific and memory sections
- Active operator highlighting
- Current calculation indicator
- Visual error feedback
- Scalable result display

## Technologies

| Technology | Version |
|---|---|
| Flutter | 3.50.1 |
| Dart | 3.14.0 |
| Git | 2.55.0 |
| Visual Studio Code | 1.149.0 |

The application uses built-in Flutter widgets and Dart mathematical libraries without additional third-party packages.

## Installation and Execution

Requirements:

- Flutter SDK
- Git
- Google Chrome or Microsoft Edge

Run the following commands from the project directory:

`flutter pub get`

`flutter run -d chrome`

## Testing

The project includes automated widget tests covering arithmetic operations, input validation, scientific functions, memory operations and error recovery.

To perform static code analysis:

`flutter analyze`

To execute automated tests:

`flutter test`

## Project Structure

- `lib/main.dart` – Application interface and calculator logic
- `test/widget_test.dart` – Automated widget tests
- `web/` – Flutter Web configuration
- `android/` – Android platform configuration
- `pubspec.yaml` – Project configuration
- `README.md` – Project documentation

## Implementation Notes

- Arithmetic operations use sequential evaluation.
- Percentage converts the current value by dividing it by 100.
- AC resets the current calculation without clearing stored memory.
- MC removes the stored memory value.
- Mobile responsiveness is tested using Chrome browser viewports.
- Native Android execution has not been tested.

## Version Control

Individual Git commits were maintained throughout