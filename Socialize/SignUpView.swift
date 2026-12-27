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

    /// At accessibility text sizes the text grows and climbs into the logo and
    /// the brighter glyphs near the top, so we hide the logo and darken the
    /// backdrop to keep the text readable.
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private enum Constants {
        static let logoHeight: CGFloat = 144
        static let logoWidth: CGFloat = 150
        static let brandColor = Color(red: 0.93, green: 0.9, blue: 0.94)
        /// The logo sits above the vertical center.
        static let logoYOffset: CGFloat = -logoHeight / 1.55
        /// The gradient is pushed down by this fraction of the height.
        static let gradientYOffsetFactor: CGFloat = 1.0 / 6.0
        /// Darkening added behind the text at accessibility sizes only.
        static let accessibilityScrimOpacity: Double = 0.45
    }

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Image("SignUpBackgroundImage")
                    .resizable()
                    .scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()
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

                // At accessibility sizes the text reaches the brighter top of the
                // screen; this even scrim darkens the photo and glyphs behind it.
                if dynamicTypeSize.isAccessibilitySize {
                    Color.black.opacity(Constants.accessibilityScrimOpacity)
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
                    buttonColor: Constants.brandColor,
                    onCreateAccount: onCreateAccount,
                    onLogIn: onLogIn)
            }
        }
    }
}

#Preview {
    SignUpView()
}
