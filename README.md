# Socialize

**An animated SwiftUI welcome screen for iPhone: a full-screen grid of alpha glyphs that scrolls and loops with no visible seam.**

![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![iOS 17.4+](https://img.shields.io/badge/iOS-17.4%2B-007AFF?logo=apple&logoColor=white)
![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-8E44AD)
[![License: MIT](https://img.shields.io/badge/License-MIT-lightgrey)](LICENSE)

It is one screen, where a user would sign up or log in. The two buttons are placeholders: there is no navigation, network or sign-in behind them yet.

<p align="center">
  <img src="docs/demo.gif" alt="The Socialize welcome screen, with a background of scrolling alpha glyphs" width="280">
</p>

## Features

- **Smooth background:** the glyphs keep scrolling at a steady pace without stutter.

## Architecture

The app is one screen: it has no storage, no networking and no third-party library. The code has three parts:

- **Screen** shows the content: it stacks the Components, a gradient and a photo in layers. The app's entry point shows it at launch.
  - e.g. one `ZStack` in `SignUpView`, shown by `SocializeApp`.
- **Components** draw the pieces of the screen.
  - e.g. `AnimatedBackground`, `AlphaIcon`, `SignUpViewBottomActions`.
- **Rules** compute the grid of the background: the cell size, the number of rows and each row's offset. They have no view and no animation, so tests check them directly.
  - e.g. `GlyphGrid`.

From front to back, the screen shows:

1. The title, the tagline and the two buttons.
   - e.g. `SignUpViewBottomActions`.
2. The logo.
   - e.g. `AlphaIcon`.
3. A gradient that darkens toward the text.
4. The animated background, a grid of glyphs.
   - e.g. `AnimatedBackground` repeats `AlphaGlyph`, which draws one `AlphaIcon` in a grid cell.
5. The background photo.

How the background moves:

- **One animated value:** the background holds one value that runs from 0 to 1 and repeats. Every row reads its offset from it, so the rows stay in step.
  - e.g. `phase` in `AnimatedBackground`.
- **Seamless loop:** even rows move right and odd rows move left, each by one cell width, so the identical glyphs line up again when the loop restarts.
- **Flattened rows:** each row is flattened into one image before it moves, so the animation moves one image per row.
  - e.g. `drawingGroup`.
- **Reduce Motion:** each row's offset reads this iOS accessibility setting, so the grid stops as soon as it turns on.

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

## Tests

- **Unit tests:** the grid of the background, with its number of rows and each row's offset.

## Accessibility

**Grade: 1/3.** Some checks done, no full WCAG 2.1 AA review.

- **Works:** text follows the user's chosen size, the layout scrolls at the largest sizes, and the background freezes with Reduce Motion.
- **To fix:** the app stays in portrait, and the moving background has no pause button.
- **Not checked:** VoiceOver on a phone, keyboard use, and text contrast over the background.

## Author

Built and maintained by [A-bv](https://github.com/A-bv) · [LinkedIn](https://www.linkedin.com/in/bba4).

## License

MIT. See [LICENSE](LICENSE).
