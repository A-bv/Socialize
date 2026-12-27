//
//  GlyphGridTests.swift
//  SocializeTests
//
//  Created by Alexandre Bevilacqua on 24.12.2026.
//

import Testing
import CoreGraphics
@testable import Socialize

struct GlyphGridTests {
    // The shorter side is 400, so the cell size is 100 (400 / 4).
    private let grid = GlyphGrid(width: 400, height: 800)

    @Test func rowCountCoversFullHeight() {
        // An exact division still adds one covering row.
        #expect(grid.rowCount == 9)
        // A non-exact division truncates, then adds the covering row.
        #expect(GlyphGrid(width: 400, height: 850).rowCount == 9)
    }

    @Test func zeroWidthGivesNoRows() {
        let empty = GlyphGrid(width: 0, height: 800)
        #expect(empty.cellSize == 0)
        #expect(empty.rowCount == 0)
        #expect(empty.glyphsPerRow == 0)
    }

    @Test func cellSizeFollowsShorterSide() {
        // The same device rotated keeps the same cell size in both orientations.
        let portrait = GlyphGrid(width: 400, height: 800)
        let landscape = GlyphGrid(width: 800, height: 400)
        #expect(portrait.cellSize == 100)
        #expect(landscape.cellSize == 100)
    }

    @Test func glyphsPerRowSpanTheWidth() {
        let portrait = GlyphGrid(width: 400, height: 800)
        let landscape = GlyphGrid(width: 800, height: 400)
        // Four cells plus one covering cell in portrait, eight plus one in landscape.
        #expect(portrait.glyphsPerRow == 5)
        #expect(landscape.glyphsPerRow == 9)
        // The row without its one extra cell already spans the full width.
        #expect(CGFloat(landscape.glyphsPerRow - 1) * landscape.cellSize >= 800)
    }

    @Test func eachRowLoopsByExactlyOneCell() {
        for row in 0..<4 {
            let travel = abs(grid.rowOffset(row: row, phase: 1) - grid.rowOffset(row: row, phase: 0))
            #expect(travel == grid.cellSize)
        }
    }

    @Test func adjacentRowsMoveInOppositeDirections() {
        let even = grid.rowOffset(row: 0, phase: 1) - grid.rowOffset(row: 0, phase: 0)
        let odd = grid.rowOffset(row: 1, phase: 1) - grid.rowOffset(row: 1, phase: 0)
        #expect(even > 0)
        #expect(odd < 0)
    }

    @Test func rowAlwaysCoversTheWidth() {
        // At every point in its loop a row must leave no gap at either edge: it
        // starts at or before the left edge and extends past the right edge.
        // Travel and direction alone pass even when a row drifts off-screen.
        let width: CGFloat = 400
        let covering = GlyphGrid(width: width, height: 800)
        let span = CGFloat(covering.glyphsPerRow) * covering.cellSize
        // Row 0 is mirrored and row 1 is not, so this covers both kinds.
        for row in 0..<2 {
            for step in 0...10 {
                let phase = CGFloat(step) / 10
                let offset = covering.rowOffset(row: row, phase: phase)
                #expect(offset <= 0)
                #expect(offset + span >= width)
            }
        }
    }
}
