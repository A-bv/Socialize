//
//  GlyphGrid.swift
//  Socialize
//
//  Created by Alexandre Bevilacqua on 08.05.2024.
//

import CoreGraphics

/// The geometry of the scrolling glyph background. It is a plain value with no
/// view or animation, so every rule here can be tested on its own.
struct GlyphGrid {
    /// Four cells span the screen width.
    static let cellsPerWidth = 4

    /// The side of one square cell.
    let cellSize: CGFloat

    init(width: CGFloat) {
        cellSize = width / CGFloat(Self.cellsPerWidth)
    }

    /// One extra cell stays filled as a row scrolls by up to one cell.
    var glyphsPerRow: Int { Self.cellsPerWidth + 1 }

    /// Rows needed to cover `height`, plus one so a non-exact division still
    /// fills the screen. Zero when there is no width to divide.
    func rowCount(forHeight height: CGFloat) -> Int {
        guard cellSize > 0 else { return 0 }
        return Int(height / cellSize) + 1
    }

    /// The horizontal offset of a row at `phase` (0 to 1). Even rows travel
    /// right, odd rows left, each by exactly one cell, so the identical glyphs
    /// line up again when the loop restarts.
    func rowOffset(row: Int, phase: CGFloat) -> CGFloat {
        isMirrored(row: row) ? (phase - 1) * cellSize : -phase * cellSize
    }

    /// Even rows draw the glyph mirrored, so the pattern alternates.
    func isMirrored(row: Int) -> Bool {
        row.isMultiple(of: 2)
    }
}
