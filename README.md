# Scientific Calculator

A simple scientific calculator application developed with Flutter and Dart.

This project was created for the homework titled **"Scientific Calculator UI & Business with Dart&Flutter"**.  
The main goal of the project is to design a calculator user interface and separate the calculation logic from the UI.

## Features

- Modern dark themed calculator UI
- Basic arithmetic operations
- Simple scientific functions
- Clean separation between UI and business logic
- No external packages used

## Supported Operations

### Basic Operations

- Addition: `7 + 8 = 15`
- Subtraction: `10 - 3 = 7`
- Multiplication: `9 × 3 = 27`
- Division: `8 ÷ 2 = 4`
- Power: `2 ^ 3 = 8`

### Scientific Operations

- `sin(30) = 0.5`
- `cos(60) = 0.5`
- `tan(45) = 1`
- `log(100) = 2`
- `sqrt(16) = 4`

## Project Structure

```text
lib/
  main.dart
  screens/
    calculator_screen.dart
  logic/
    calculator_engine.dart
```

## File Responsibilities

- `main.dart`: Starts the Flutter application.
- `calculator_screen.dart`: Contains the calculator UI and simple state management.
- `calculator_engine.dart`: Contains the calculation and business logic.

## Technical Details

- Flutter and Dart are used.
- `dart:math` is used for scientific calculations.
- The UI and calculation logic are separated.
- The app uses a simple `StatefulWidget` structure.

## Limitations

This project intentionally supports simple calculations only.

Supported:

- One basic operation at a time, such as `7+8`
- Simple scientific functions, such as `sin(30)` or `sqrt(16)`

Not supported:

- Full expression parsing
- Nested parentheses
- Complex expressions like `sin(30)+sqrt(16)`
- Operation priority such as `7+8×2`

Invalid inputs return `Error` instead of crashing the application.

## How to Run

Get dependencies:

```bash
flutter pub get
```

Run the project:

```bash
flutter run
```

For Windows desktop:

```bash
flutter run -d windows
```