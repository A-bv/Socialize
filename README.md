# Socialize

An animated SwiftUI welcome screen for iPhone.

![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![iOS 17.4+](https://img.shields.io/badge/iOS-17.4%2B-000000?logo=apple&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-iPhone-lightgrey)
![License](https://img.shields.io/badge/License-MIT-green)

<p align="center">
  <img src="docs/demo.gif" alt="The Socialize welcome screen, with a background of scrolling alpha glyphs" width="280">
</p>

## What it is

One screen: a sign-up and log-in landing with a background of scrolling alpha
glyphs. The two buttons are placeholders. There is no navigation, no network
and no sign-in behind them yet.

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

### Limits

There is no backend. The custom design fonts are not bundled, so the screen
uses the system font. Reduce Motion is read at launch, so turning it on while
the screen is open does not stop the scroll. Each of the title's two lines is
held to one line and shrinks at the largest text sizes by design, rather than
wrapping.

## Accessibility

Text scales with Dynamic Type. The background and the logo are hidden from
VoiceOver, so it reads only the title, the tagline and the buttons. The
background holds still when Reduce Motion is on at launch.

## Requirements

Xcode 16 or later, which has the Swift 6 language mode. iOS 17.4 or later.
iPhone only.

## Run

```bash
git clone https://github.com/A-bv/Socialize.git
cd Socialize
open Socialize.xcodeproj
```

Press ⌘R on an iOS 17.4 or later simulator.

## Tests

There are none. The only logic is the background geometry: `rowCount`,
`rowOffset` and `isMirrored`, in `AnimatedBackground` and `AlphaGlyph`. It is
checked by eye in the simulator.

## License

MIT. See [LICENSE](LICENSE).
