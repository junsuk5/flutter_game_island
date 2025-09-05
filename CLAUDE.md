# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Flutter Game Island** is a Flutter game built with the Flame engine (v1.32.0). The game uses a scene-based architecture with routing for navigation between different game screens.

## Architecture

### Core Components

- **MyGame** (`lib/game.dart`): Main game class extending FlameGame with RouterComponent for scene management
- **RouterComponent**: Handles navigation between game scenes, initialized with 'home' as the default route
- **Scene System**: Scene-based architecture located in `lib/scene/` with components for different game screens

### Key Architecture Patterns

- **Scene-based Navigation**: Uses Flame's RouterComponent with route definitions mapping scene names to constructors
- **Component System**: Follows Flame's component-entity pattern where scenes are components added to the game
- **Asset Loading**: Sprites loaded asynchronously via `game.loadSprite()` method with paths relative to assets directory

### Project Structure

```
lib/
├── main.dart              # App entry point with GameWidget
├── game.dart              # Main game class with router setup
└── scene/
    └── home/
        └── home_scene.dart # Home screen component
```

## Development Commands

### Running the Game
```bash
flutter run
```

### Building
```bash
# Debug build
flutter build apk --debug

# Release build  
flutter build apk --release
```

### Testing and Quality
```bash
# Run tests
flutter test

# Analyze code
flutter analyze

# Check formatting
dart format --set-exit-if-changed .
```

## Asset Management

Assets are defined in `pubspec.yaml` under the `flutter.assets` section:
- Background sprites: `assets/sprites/home_bg.png`, `assets/sprites/play_bg.png`
- UI elements: `assets/sprites/home_play_button.png`

Asset loading in scenes uses the pattern:
```dart
final sprite = await game.loadSprite('assets/sprites/filename.png');
add(SpriteComponent(sprite: sprite, size: game.size));
```

## Common Issues

**Background Not Displaying**: Check that:
1. Asset path in `pubspec.yaml` matches the actual file location
2. Asset file exists in the specified directory
3. `loadSprite()` path parameter matches the asset declaration
4. SpriteComponent is properly added to the scene with `add()`
5. Game size is properly set for the SpriteComponent

## Framework Details

- **Flutter SDK**: ^3.9.0
- **Flame Engine**: ^1.32.0
- **Material Design**: Enabled for UI components
- **Platform Support**: Android (configured), iOS (configured)