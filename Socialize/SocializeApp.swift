//
//  SocializeApp.swift
//  Socialize
//
//  Created by Alexandre Bevilacqua on 04.05.2024.
//

import SwiftUI

/// App entry point. There is one screen, so the window shows it directly.
@main
struct SocializeApp: App {
    var body: some Scene {
        WindowGroup {
            SignUpView()
        }
    }
}
