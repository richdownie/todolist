# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Development Commands

This is a SwiftUI iOS application built with Xcode. Use the following commands for development:

### Building and Running
- `xcodebuild -project todolist.xcodeproj -scheme todolist -destination 'platform=iOS Simulator,name=iPhone 16 Plus,OS=26.0' build` - Build the app for iOS Simulator
- `xcodebuild -project todolist.xcodeproj -scheme todolist -destination 'platform=iOS Simulator,name=iPhone 16 Plus,OS=26.0' build-for-testing` - Build for testing
- Open in Xcode: `open todolist.xcodeproj` - Launch Xcode IDE

### Testing
**Note: To make tests visible, boot the simulator first then run tests on the same device:**

- `xcrun simctl boot 'iPhone 16 Plus' && xcodebuild test -project todolist.xcodeproj -scheme todolist -destination 'platform=iOS Simulator,name=iPhone 16 Plus,OS=26.0'` - Run all tests (with visible simulator)
- `xcrun simctl boot 'iPhone 16 Plus' && xcodebuild test -project todolist.xcodeproj -scheme todolist -destination 'platform=iOS Simulator,name=iPhone 16 Plus,OS=26.0' -only-testing:todolistTests` - Run unit tests only (with visible simulator)
- `xcrun simctl boot 'iPhone 16 Plus' && xcodebuild test -project todolist.xcodeproj -scheme todolist -destination 'platform=iOS Simulator,name=iPhone 16 Plus,OS=26.0' -only-testing:todolistUITests` - Run UI tests only (with visible simulator)

**Individual Test Examples:**
- `xcrun simctl boot 'iPhone 16 Plus' && xcodebuild test -project todolist.xcodeproj -scheme todolist -destination 'platform=iOS Simulator,name=iPhone 16 Plus,OS=26.0' -only-testing:todolistUITests/todolistUITests/testAddAndDeleteTodo` - Run specific UI test

## Project Architecture

This is a multi-platform SwiftUI application with the following structure:

### Targets
- **todolist**: Main app target (iOS, macOS, visionOS)
- **todolistTests**: Unit tests using Swift Testing framework
- **todolistUITests**: UI tests using XCTest framework

### Key Files
- `todolist/todolistApp.swift`: App entry point with @main struct
- `todolist/ContentView.swift`: Main SwiftUI view containing todo list functionality with TodoItem model and CRUD operations
- `todolist/Assets.xcassets/`: App icons and color assets

### Application Features
- Todo list with add/delete functionality
- UI uses accessibility identifiers for testing
- TodoItem model with id, title, isCompleted flag (currently unused), and creation timestamp
- SwiftUI List-based interface with navigation

### Platform Support
The app is configured to support:
- iOS 18.0+ (iPhone/iPad)
- macOS 15.0+
- visionOS 2.0+

### Build Configuration
- Uses automatic code signing
- App Sandbox enabled
- SwiftUI Previews enabled
- Modern Swift concurrency features enabled (MainActor isolation)
- Swift 5.0 with upcoming language features
- Xcode Cloud CI/CD configured (`.xcode-cloud.yml`) with build/test workflows for main/develop branches and archive/distribute for version tags