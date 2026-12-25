//
//  SignUpViewBottomActions.swift
//  Socialize
//
//  Created by Alexandre Bevilacqua on 09.05.2024.
//

import SwiftUI

/// The lower half of the welcome screen: the title, the tagline and the
/// sign-up and log-in buttons. The buttons take closures; they default to no-op
/// because no flow is wired yet.
struct SignUpViewBottomActions: View {
    let buttonColor: Color
    var onCreateAccount: () -> Void = {}
    var onLogIn: () -> Void = {}

    // Sizes scale with Dynamic Type instead of being pinned to fixed points.
    // NOTE: the design calls for the custom "Krok" / "Roboto" faces; until they
    // are bundled and registered under `UIAppFonts`, the system font is used on
    // purpose (rather than silently substituted). Swap in `Font.custom(...)`
    // here once the resources exist.
    @ScaledMetric(relativeTo: .largeTitle) private var titleSize: CGFloat = 54
    @ScaledMetric(relativeTo: .body) private var bodySize: CGFloat = 16

    private enum Constants {
        static let cornerRadius = 8.0
        static let buttonMinHeight: CGFloat = 60
        static let buttonPadding: CGFloat = 20
        /// Apple's minimum comfortable tap target.
        static let minTapTarget: CGFloat = 44
    }

    private var titleFont: Font {
        .system(size: titleSize, weight: .bold, design: .rounded)
    }

    var body: some View {
        // The content fills the screen and sits at the bottom at normal text
        // sizes (the leading spacer), and scrolls once the largest Dynamic Type
        // sizes make it taller than the screen.
        GeometryReader { proxy in
            ScrollView {
                VStack(spacing: 0) {
                    Spacer(minLength: 0)
                    title
                    tagline
                        .padding()
                    createAccountButton
                        .padding(.bottom, Constants.buttonPadding)
                    logInLine
                }
                .frame(maxWidth: .infinity)
                .padding()
                .frame(minHeight: proxy.size.height)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
    }

    /// Both lines read as a single heading to VoiceOver.
    private var title: some View {
        Text("Welcome to\nSocialize")
            .font(titleFont)
            .lineLimit(2)
            .minimumScaleFactor(0.6)
            .multilineTextAlignment(.center)
            .foregroundStyle(buttonColor)
            .frame(maxWidth: .infinity)
            .accessibilityAddTraits(.isHeader)
    }

    private var tagline: some View {
        Text("Connect with friends and the world around you.")
            .font(.system(size: bodySize))
            .multilineTextAlignment(.center)
            .foregroundStyle(buttonColor)
            .frame(maxWidth: .infinity)
    }

    private var createAccountButton: some View {
        Button(action: onCreateAccount) {
            Text("Create an account")
                .font(.headline)
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
                .frame(minHeight: Constants.buttonMinHeight)
                .background(buttonColor)
                .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius))
        }
    }

    /// The prompt and the log-in button sit side by side when they fit, and
    /// stack once large text sizes make the single line too wide.
    private var logInLine: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 4) {
                prompt
                logInButton
            }
            VStack(spacing: 4) {
                prompt
                logInButton
            }
        }
        // Read the prompt and the button as one "Already have an account? Log in".
        .accessibilityElement(children: .combine)
    }

    private var prompt: some View {
        Text("Already have an account?")
            .foregroundStyle(buttonColor)
            .multilineTextAlignment(.center)
    }

    private var logInButton: some View {
        Button(action: onLogIn) {
            Text("Log in")
                .bold()
                .foregroundStyle(buttonColor)
                .frame(minHeight: Constants.minTapTarget)
                .contentShape(Rectangle())
        }
    }
}

#Preview {
    ZStack {
        Color.black
        SignUpViewBottomActions(buttonColor: .white)
    }
}
