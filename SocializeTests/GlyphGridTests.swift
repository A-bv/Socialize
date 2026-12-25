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
    // width 400 gives a cell size of 100 (400 / 4).
    private let grid = GlyphGrid(width: 400)

    @Test func rowCountCoversFullHeight() {
        // An exact division still adds one covering row.
        #expect(grid.rowCount(forHeight: 800) == 9)
        // A non-exact division truncates, then adds the covering row.
        #expect(grid.rowCount(forHeight: 850) == 9)
    }

    @Test func zeroWidthGivesNoRows() {
        let empty = GlyphGrid(width: 0)
        #expect(empty.cellSize == 0)
        #expect(empty.rowCount(forHeight: 800) == 0)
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
}
