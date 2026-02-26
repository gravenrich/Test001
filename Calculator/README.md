# iOS Calculator App

A fully functional iOS Calculator app built with SwiftUI, replicating the classic iOS Calculator design.

## Features

- **Basic arithmetic**: Addition, Subtraction, Multiplication, Division
- **Special functions**: Percentage (%), Toggle sign (+/−), Clear (AC)
- **Decimal support**: Full floating-point arithmetic
- **Error handling**: Division by zero protection
- **Adaptive display**: Font size adjusts to fit long numbers
- **iOS-style UI**: Black background with orange operator buttons

## Requirements

- Xcode 14.0+
- iOS 16.0+
- Swift 5.0+

## Project Structure

```
Calculator/
├── Calculator.xcodeproj/
│   └── project.pbxproj
└── Calculator/
    ├── CalculatorApp.swift       # App entry point (@main)
    ├── ContentView.swift         # SwiftUI UI layout & button grid
    ├── CalculatorViewModel.swift # Calculator logic & state management
    ├── Info.plist
    └── Assets.xcassets/
        ├── AppIcon.appiconset/
        └── AccentColor.colorset/
```

## How to Run

1. Open `Calculator.xcodeproj` in Xcode
2. Select an iPhone simulator or connected device
3. Press `⌘ + R` to build and run

## Architecture

The app follows the **MVVM** (Model-View-ViewModel) pattern:

- **`ContentView.swift`** — SwiftUI view displaying the calculator layout
- **`CalculatorViewModel.swift`** — Business logic, state management, arithmetic operations
- **`CalculatorApp.swift`** — App entry point using `@main`

## Calculator Layout

```
┌─────────────────────────────┐
│                           0 │  ← Display
├──────┬──────┬──────┬────────┤
│  AC  │ +/−  │  %   │   ÷   │
├──────┼──────┼──────┼────────┤
│  7   │  8   │  9   │   ×   │
├──────┼──────┼──────┼────────┤
│  4   │  5   │  6   │   −   │
├──────┼──────┼──────┼────────┤
│  1   │  2   │  3   │   +   │
├────────────┬──────┼────────┤
│     0      │  .   │   =   │
└────────────┴──────┴────────┘
```
