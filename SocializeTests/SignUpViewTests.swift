//
//  SignUpViewTests.swift
//  SocializeTests
//
//  Created by Alexandre Bevilacqua on 29.12.2026.
//

import Testing
@testable import Socialize

struct SignUpViewTests {
    // The logo hides and the background darkens when the text is large or the
    // screen is short, so the text stays readable.

    @Test func largeTextUsesTheCompactBackdrop() {
        #expect(SignUpView.usesCompactBackdrop(isAccessibilityTextSize: true, isShortScreen: false))
    }

    @Test func shortScreenUsesTheCompactBackdrop() {
        #expect(SignUpView.usesCompactBackdrop(isAccessibilityTextSize: false, isShortScreen: true))
    }

    @Test func largeTextOnAShortScreenStaysCompact() {
        #expect(SignUpView.usesCompactBackdrop(isAccessibilityTextSize: true, isShortScreen: true))
    }

    @Test func normalTextOnATallScreenKeepsTheLogo() {
        #expect(!SignUpView.usesCompactBackdrop(isAccessibilityTextSize: false, isShortScreen: false))
    }
}
