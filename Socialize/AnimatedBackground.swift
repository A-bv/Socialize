//
//  AnimatedBackground.swift
//  Socialize
//
//  Created by Alexandre Bevilacqua on 08.05.2024.
//

import SwiftUI

/// A full-screen grid of α glyphs that scrolls sideways and loops. Rows
/// alternate direction. One animated value drives them all, so the rows stay in
/// step and the loop has no visible seam.
struct AnimatedBackground: View {
    let glyphColor: Color

    /// Read at launch: the grid does not scroll when Reduce Motion is on. A
    /// change made while this screen is open is not applied.
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// Goes 0 to 1 over one cycle, then repeats. Every row's offset is derived
    /// from it, so one animation drives the whole grid.
    @State private var phase: CGFloat = 0
    private let cycleDuration: Double = 20

    private enum Constants {
        /// A cell is a quarter of the width, so four cells span the screen.
        static let cellsPerWidth = 4
        /// One extra cell stays filled as a row scrolls by up to one cell.
        static let glyphsPerRow = cellsPerWidth + 1
    }

    var body: some View {
        GeometryReader { proxy in
            let cellSize = proxy.size.width / CGFloat(Constants.cellsPerWidth)
            let rowCount = rowCount(forHeight: proxy.size.height, cellSize: cellSize)

            VStack(spacing: 0) {
                ForEach(0..<rowCount, id: \.self) { rowIndex in
                    HStack(spacing: 0) {
                        ForEach(0..<Constants.glyphsPerRow, id: \.self) { _ in
                            AlphaGlyph(
                                color: glyphColor,
                                cellSize: cellSize,
                                rowIndex: rowIndex)
                        }
                    }
                    // Flatten each row into one image with drawingGroup.
                    .drawingGroup()
                    .offset(x: rowOffset(row: rowIndex, cellWidth: cellSize))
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

    /// Even rows travel right (-w to 0), odd rows left (0 to -w). Each spans one
    /// cell width, so the identical glyphs line up again at the restart.
    private func rowOffset(row: Int, cellWidth: CGFloat) -> CGFloat {
        row.isMultiple(of: 2) ? (phase - 1) * cellWidth : -phase * cellWidth
    }

    private func rowCount(forHeight height: CGFloat, cellSize: CGFloat) -> Int {
        guard cellSize > 0 else { return 0 }
        // +1 so the grid still covers the screen when the division is not exact.
        return Int(height / cellSize) + 1
    }
}
