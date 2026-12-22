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
    let onCreateAccount: () -> Void = {}
    let onLogIn: () -> Void = {}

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
    }

    private var titleFont: Font {
        .system(size: titleSize, weight: .bold, design: .rounded)
    }

    var body: some View {
        VStack {
            Spacer()
            Text("Welcome to")
                .font(titleFont)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .multilineTextAlignment(.center)
                .foregroundStyle(buttonColor)
                .frame(maxWidth: .infinity, alignment: .center)
            Text("Socialize")
                .font(titleFont)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .multilineTextAlignment(.center)
                .foregroundStyle(buttonColor)
                .frame(maxWidth: .infinity, alignment: .center)
            Text("Connect with friends and the world around you.")
                .font(.system(size: bodySize))
                .multilineTextAlignment(.center)
                .foregroundStyle(buttonColor)
                .frame(maxWidth: .infinity, alignment: .center)
                .padding()

            Button(action: onCreateAccount) {
                Text("Create an account")
                    .font(.headline)
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: Constants.buttonMinHeight)
                    .background(buttonColor)
                    .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius))
            }
            .padding(.bottom, Constants.buttonPadding)

            HStack {
                Text("Already have an account? ")
                    .foregroundStyle(buttonColor)
                Button(action: onLogIn) {
                    Text("Log in")
                        .bold()
                        .foregroundStyle(buttonColor)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ZStack {
        Color.black
        SignUpViewBottomActions(buttonColor: .white)
    }
}
