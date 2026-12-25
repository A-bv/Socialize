//
//  AnimatedBackground.swift
//  Socialize
//
//  Created by Alexandre Bevilacqua on 08.05.2024.
//

import SwiftUI

/// A full-screen grid of α glyphs that scrolls sideways and loops. Rows
/// alternate direction. One animated value drives them all, so the rows stay in
/// step and the loop has no visible seam. The layout rules live in `GlyphGrid`.
struct AnimatedBackground: View {
    let glyphColor: Color

    /// When Reduce Motion is on the grid holds still. Each row's offset reads
    /// this directly, so turning the setting on freezes the grid at once, even
    /// while the screen is open; `onChange` also halts the driving animation.
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var phase: CGFloat = 0
    private let cycleDuration: Double = 20

    var body: some View {
        GeometryReader { proxy in
            let grid = GlyphGrid(width: proxy.size.width)
            let rows = grid.rowCount(forHeight: proxy.size.height)

            VStack(spacing: 0) {
                ForEach(0..<rows, id: \.self) { row in
                    HStack(spacing: 0) {
                        ForEach(0..<grid.glyphsPerRow, id: \.self) { _ in
                            AlphaGlyph(
                                color: glyphColor,
                                cellSize: grid.cellSize,
                                mirrored: grid.isMirrored(row: row))
                        }
                    }
                    // Flatten each row into one image with drawingGroup.
                    .drawingGroup()
                    .offset(x: reduceMotion ? 0 : grid.rowOffset(row: row, phase: phase))
                }
            }
            .onChange(of: reduceMotion, initial: true) { _, isOn in
                if isOn {
                    // Replace the repeating animation with an instant one to stop it.
                    withAnimation(.linear(duration: 0)) { phase = 0 }
                } else {
                    withAnimation(.linear(duration: cycleDuration).repeatForever(autoreverses: false)) {
                        phase = 1
                    }
                }
            }
        }
        .ignoresSafeArea()
    }
}
