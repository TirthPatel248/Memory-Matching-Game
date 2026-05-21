# 🧠 Memory Matching Game

A fun and interactive memory matching card game built with **Flutter/Dart**. Match 10 pairs of adorable animal cards in a 4×5 grid layout!

## 📱 Features

## 📸 Screenshots

### Gameplay
![Memory Match Gameplay](screenshots/gameplay.png)



- **4×5 Card Grid** — 20 cards total with 10 matching animal pairs
- **Smooth Flip Animations** — 3D card flip effect when tapping cards
- **Match Detection** — Matched pairs stay face-up with a green highlight
- **Move Counter** — Tracks the number of attempts
- **Pairs Counter** — Shows progress (matched pairs out of 10)
- **Win Detection** — Congratulations dialog when all pairs are found
- **Restart Button** — Reset and shuffle cards at any time
- **Responsive Design** — Works on Android, iOS, and Chrome (Web)
- **Animal Theme** — 10 unique cute cartoon animal cards (Cat, Dog, Elephant, Lion, Panda, Fox, Owl, Dolphin, Tiger, Rabbit)

## 🏗️ Project Structure

```
memory_matching_game/
├── lib/
│   ├── main.dart                 # App entry point and theme configuration
│   ├── models/
│   │   └── card_model.dart       # Card data model (id, name, image, state)
│   ├── screens/
│   │   └── game_screen.dart      # Main game screen with grid and game logic
│   └── widgets/
│       └── memory_card.dart      # Animated flip card widget
├── assets/
│   └── images/
│       ├── card_back.png         # Card back design (purple "?" pattern)
│       ├── cat.png               # Animal card images
│       ├── dog.png
│       ├── elephant.png
│       ├── lion.png
│       ├── panda.png
│       ├── fox.png
│       ├── owl.png
│       ├── dolphin.png
│       ├── tiger.png
│       └── rabbit.png
├── test/
│   └── widget_test.dart          # Basic widget test
├── pubspec.yaml                  # Flutter project configuration
├── analysis_options.yaml         # Dart linting rules
├── .gitignore                    # Git ignore rules
└── README.md                     # This file
```

## ⚙️ Prerequisites

- **Flutter SDK** (3.0.0 or higher): [Install Flutter](https://docs.flutter.dev/get-started/install)
- **Android Studio** (for Android emulator) or **Xcode** (for iOS simulator)
- **Chrome** browser (for web testing)
- **Git** (for version control)

## 🚀 Setup & Installation

### 1. Clone the Repository

```bash
git clone <your-github-repo-url>
cd memory_matching_game
```

### 2. Generate Platform Files

Since this project contains the core Flutter/Dart code and assets, you need to generate the platform-specific files:

```bash
flutter create .
```

This generates the `android/`, `ios/`, `web/`, and other platform directories.

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Verify Setup

```bash
flutter doctor
```

Make sure all required components show ✅.

## ▶️ Running the App

### Run on Android Emulator

1. Open Android Studio → AVD Manager → Start an emulator
2. Run:
```bash
flutter run
```
Or select the Android device and press Run in your IDE.

### Run on iOS Simulator (macOS only)

1. Open Xcode → Simulator
2. Run:
```bash
flutter run
```

### Run on Chrome (Web)

```bash
flutter run -d chrome
```

### Run on a Physical Device

1. Connect your device via USB
2. Enable Developer Mode and USB Debugging
3. Run:
```bash
flutter run
```

## 🎮 How to Play

1. **Tap a card** to flip it and reveal the animal
2. **Tap a second card** to try to find a match
3. If the two cards **match**, they stay face-up (highlighted in green)
4. If they **don't match**, they flip back after a brief delay
5. **Keep matching** until all 10 pairs are found
6. Try to complete the game in as **few moves** as possible!

## 🎨 Design Details

- **Color Scheme**: Purple gradient background (Material Design 3)
- **Card Back**: Custom blue/purple gradient with "?" symbol
- **Card Front**: White card with animal image and name label
- **Matched Cards**: Green border and background highlight
- **Typography**: Clean, bold text for counters and labels
- **Animations**: 3D perspective flip using `Transform` with `rotateY`

## 🛠️ Technical Implementation

### State Management
- Uses Flutter's built-in `setState()` for game state
- Card states tracked via `CardModel` (isFaceUp, isMatched)
- Game logic in `GameScreen` (move counting, match detection, win condition)

### Card Flip Animation
- `AnimationController` with `SingleTickerProviderStateMixin`
- 3D transform using `Matrix4.rotateY()` with perspective
- Smooth 400ms ease-in-out transitions

### Responsive Layout
- `LayoutBuilder` calculates card sizes based on available space
- `GridView` with 4 fixed columns adapts to screen size
- Works on phones, tablets, and web browsers

## 📝 CS5450 - Mobile Programming
**Exercise 2: Memory Matching Flutter Game**
- Course: CS5450 Mobile Programming
- Instructor: Dr. Sabah Mohammed
- Department of Computer Science

## 📄 License

This project was created as a course assignment for CS5450 Mobile Programming.
