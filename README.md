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

The screen is made only of **views** (what the user sees). The calculations for the moving background are apart, in the **Grid**, so tests can check them without the screen.

<p align="center">
  <a href="docs/architecture-dark.png">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="docs/architecture-dark.png">
      <img src="docs/architecture-light.png" width="100%" alt="View-based architecture diagram: when the app starts, the App starts the Screen. The Screen is made of Components and shows the Assets. Components show the Assets and ask the Grid where the moving rows go.">
    </picture>
  </a>
  <br>
  <sub>Full size: <a href="docs/architecture-light.png">light</a> · <a href="docs/architecture-dark.png">dark</a></sub>
</p>

<details>
<summary><b>Architecture alternatives</b></summary>

- **MVVM:** puts the logic behind a screen in a ViewModel, but this screen loads no data and its buttons do nothing.
- **MVC:** made for view controllers, which SwiftUI doesn't have.

</details>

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

Meets every [WCAG 2.1 AA](https://www.w3.org/WAI/WCAG21/quickref/) criterion, self-assessed on December 28, 2026.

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
