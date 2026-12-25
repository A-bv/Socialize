# Socialize

**An animated SwiftUI welcome screen for iPhone — a full-screen grid of alpha glyphs that scrolls and loops with no visible seam.**

![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![iOS 17.4+](https://img.shields.io/badge/iOS-17.4%2B-007AFF?logo=apple&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-0A84FF?logo=swift&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

One screen: a sign-up and log-in landing over the scrolling background. The two
buttons are placeholders — there is no navigation, network or sign-in behind
them yet.

<p align="center">
  <img src="docs/demo.gif" alt="The Socialize welcome screen, with a background of scrolling alpha glyphs" width="280">
</p>

## Features

- **Seamless, efficient background** — a full-screen grid of alpha glyphs scrolls and loops with no visible seam, driven by one animated value and flattened per row, so it stays smooth without a stack of animations.
- **Built for accessibility** — text scales with Dynamic Type, the lower half scrolls and the log-in line stacks at the largest sizes, the background freezes when Reduce Motion is on, and VoiceOver reads only the title, tagline and buttons.

## How it works

The screen is one ZStack in `SignUpView`. Its layers, front to back:

```
SignUpViewBottomActions   title, tagline, two buttons
AlphaIcon                 the logo
LinearGradient            darkens toward the text
AnimatedBackground        the glyph grid: AlphaGlyph tiles AlphaIcon, one phase scrolls every row
Image                     the background photo
```

The grid scrolls from a single animated value. `AnimatedBackground` holds a
`phase` that runs from 0 to 1 and repeats. Every row reads its offset from that
one value, so the rows stay in step. Even rows move right, odd rows move left,
each by one cell width, so the identical glyphs line up again and the loop has
no visible seam. Each row is flattened into one image with `drawingGroup`.

## Build & run

Requires Xcode 16 or later (Swift 6 language mode) and iOS 17.4 or later. iPhone
only.

```bash
git clone https://github.com/A-bv/Socialize.git
cd Socialize
open Socialize.xcodeproj
```

Press ⌘R to run on a simulator, or ⌘U to run the tests.

## Tests

A Swift Testing target covers the background geometry in `GlyphGrid`: how many
rows fill the screen, each row's offset, and the mirrored direction — checking
that the loop advances exactly one cell with no seam and that adjacent rows move
in opposite directions.

## Author

Built and maintained by [A-bv](https://github.com/A-bv) · [LinkedIn](https://www.linkedin.com/in/bba4).

## License

MIT. See [LICENSE](LICENSE).
