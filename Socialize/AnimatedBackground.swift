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

    /// Read at launch: the grid does not scroll when Reduce Motion is on. A
    /// change made while this screen is open is not applied.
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
                    .offset(x: grid.rowOffset(row: row, phase: phase))
                }
            }
            .onAppear {
                guard phase == 0, !reduceMotion else { return }
                withAnimation(.linear(duration: cycleDuration).repeatForever(autoreverses: false)) {
                    phase = 1
                }
            }
        }
        .ignoresSafeArea()
    }
}
