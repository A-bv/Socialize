//
//  SignUpView.swift
//  Socialize
//
//  Created by Alexandre Bevilacqua on 08.05.2024.
//

import SwiftUI

/// The welcome screen. It layers a photo, the scrolling glyph background, a
/// darkening gradient, the logo and the sign-up actions in one ZStack.
struct SignUpView: View {
    var onCreateAccount: () -> Void = {}
    var onLogIn: () -> Void = {}

    /// When the text is large, or the screen is short in landscape, the text
    /// grows or climbs into the logo and the brighter glyphs near the top, so we
    /// hide the logo and darken the backdrop to keep the text readable.
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    /// Large text or a short (landscape) screen hides the logo and adds a scrim.
    private var usesCompactBackdrop: Bool {
        Self.usesCompactBackdrop(
            isAccessibilityTextSize: dynamicTypeSize.isAccessibilitySize,
            isShortScreen: verticalSizeClass == .compact)
    }

    /// Kept apart from the environment, so it can be tested.
    static func usesCompactBackdrop(isAccessibilityTextSize: Bool, isShortScreen: Bool) -> Bool {
        isAccessibilityTextSize || isShortScreen
    }

    private enum Constants {
        static let logoHeight: CGFloat = 144
        static let logoWidth: CGFloat = 150
        static let brandColor = Color(red: 0.93, green: 0.9, blue: 0.94)
        /// The logo sits above the vertical center.
        static let logoYOffset: CGFloat = -logoHeight / 1.55
        /// The gradient is pushed down by this fraction of the height.
        static let gradientYOffsetFactor: CGFloat = 1.0 / 6.0
        /// Darkening added behind the text when the backdrop is compact.
        static let scrimOpacity: Double = 0.55
    }

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                // Its own geometry reader, freed of the safe area, so the photo
                // fills the whole screen — including the notch and home-indicator
                // margins in landscape — instead of leaving a band on the side.
                GeometryReader { screen in
                    Image("SignUpBackgroundImage")
                        .resizable()
                        .scaledToFill()
                        .frame(width: screen.size.width, height: screen.size.height)
                        .clipped()
                }
                .ignoresSafeArea()
                .accessibilityHidden(true)

                AnimatedBackground(glyphColor: Constants.brandColor)
                    .accessibilityHidden(true)

                // Clear at the top fading to black at the center, pushed down a
                // sixth of the height, so the lower half reads dark behind text.
                LinearGradient(
                    gradient: Gradient(colors: [.clear, .black]),
                    startPoint: .top,
                    endPoint: .center)
                    .ignoresSafeArea()
                    .offset(y: proxy.size.height * Constants.gradientYOffsetFactor)

                // When the text reaches the brighter top of the screen, this even
                // scrim darkens the photo and glyphs behind it instead of the logo.
                if usesCompactBackdrop {
                    Color.black.opacity(Constants.scrimOpacity)
                        .ignoresSafeArea()
                } else {
                    AlphaIcon(
                        frameSize: CGSize(
                            width: Constants.logoWidth,
                            height: Constants.logoHeight),
                        color: Constants.brandColor)
                        .offset(y: Constants.logoYOffset)
                        .accessibilityHidden(true)
                }

                SignUpViewBottomActions(
                    brandColor: Constants.brandColor,
                    onCreateAccount: onCreateAccount,
                    onLogIn: onLogIn)
            }
        }
    }
}

#Preview {
    SignUpView()
}
