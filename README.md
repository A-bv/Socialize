# Socialize

**An animated welcome screen for a social app, made with SwiftUI.**

![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![iOS 17.4+](https://img.shields.io/badge/iOS-17.4%2B-007AFF?logo=apple&logoColor=white)
![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-8E44AD)
[![License: MIT](https://img.shields.io/badge/License-MIT-lightgrey)](LICENSE)

It is a single screen, where a new user would sign up or log in.

<p align="center">
  <img src="docs/demo.gif" alt="The Socialize welcome screen, with rows of symbols moving in the background" width="280">
</p>

## Features

- **Moving background:** a pattern made from the logo moves endlessly behind the text.
- **Readable at any size:** the screen adapts to large text.

This is a design demo: the two buttons do nothing.

## Architecture

The app is one screen, with no data to load or save. Its code has three parts:

- **Screen:** stacks the pieces, e.g. the text over the moving background.
- **Components:** draw the pieces, e.g. the logo.
- **Grid:** calculates how the background rows fit and move. Tests check it without the screen.

## Technical choices

### Animated background

Rows of symbols slide in opposite directions, in an endless loop.

- **How:** a single animation moves all the rows. Each row slides by one symbol, then starts again.
- **Why:** the symbols of a row are identical, so nobody sees the restart.
- **`drawingGroup`:** turns each row into one image. The animation moves one image per row, not every symbol.

## Tests

- **Unit tests (Swift Testing):** the rows fill the screen, move in opposite directions and loop exactly. The logo hides when the text is large or the screen is short.
- **No CI:** the tests run in Xcode, to keep the project small.

## Accessibility

**Grade: 3/3.** Every WCAG 2.1 AA criterion met, self-assessed on December 28, 2026.

## Build & run

Requires Xcode 16 or later.

```sh
git clone https://github.com/A-bv/Socialize.git
cd Socialize
open Socialize.xcodeproj
```

Press **⌘R** to run the app and **⌘U** to run the tests, or from the terminal:

```sh
xcodebuild test -project Socialize.xcodeproj -scheme Socialize \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

Replace `iPhone 17 Pro` with any iPhone simulator listed by `xcrun simctl list devices available`.

## Author

Built and maintained by [A-bv](https://github.com/A-bv) · [LinkedIn](https://www.linkedin.com/in/bba4).

## License

MIT. See [LICENSE](LICENSE).
