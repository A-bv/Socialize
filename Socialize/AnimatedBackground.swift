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

    /// When Reduce Motion is on the grid holds still. The grid's `id` is tied to
    /// the setting, so turning it on rebuilds the grid and tears down the running
    /// scroll animation, which stops the motion at once even while the screen is
    /// open. Each row's offset then reads the setting and stays at rest.
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var phase: CGFloat = 0
    private let cycleDuration: Double = 20

    var body: some View {
        GeometryReader { proxy in
            let grid = GlyphGrid(width: proxy.size.width, height: proxy.size.height)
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
                    phase = 0
                } else {
                    withAnimation(.linear(duration: cycleDuration).repeatForever(autoreverses: false)) {
                        phase = 1
                    }
                }
            }
            // Rebuild the grid when Reduce Motion changes, so the repeating
            // animation is discarded. Resetting `phase` alone does not stop it.
            .id(reduceMotion)
        }
        .ignoresSafeArea()
    }
}
