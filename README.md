# iOS-demo

Native SwiftUI demo of the Material You 3 Home screen.

## Requirements

- macOS with Xcode 27
- iOS Simulator (iPhone 16 / 393×852 recommended)

## Generate and run

```bash
xcodegen generate
xcodebuild -scheme MaterialYouHome -destination 'platform=iOS Simulator,name=iPhone 16 Fidelity' -derivedDataPath build build
xcrun simctl install booted build/Build/Products/Debug-iphonesimulator/MaterialYouHome.app
xcrun simctl launch booted com.demo.MaterialYouHome
```

Launch with a preselected tab:

```bash
xcrun simctl launch booted com.demo.MaterialYouHome -selectedTab Explore
```

## Tests

```bash
xcodebuild -scheme MaterialYouHome -destination 'platform=iOS Simulator,name=iPhone 16 Fidelity' -derivedDataPath build test
```
