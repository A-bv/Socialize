//
//  AlphaGlyph.swift
//  Socialize
//
//  Created by Alexandre Bevilacqua on 08.05.2024.
//

import SwiftUI

/// One α glyph, sized to a grid cell. It does not move on its own: the parent
/// row applies the horizontal scroll. Even rows draw it mirrored, so the
/// pattern alternates.
struct AlphaGlyph: View {
    let color: Color
    let cellSize: CGFloat
    let rowIndex: Int

    private enum Constants {
        /// The outline variant of the α mark used for the background.
        static let asset = "AlphaRE"
        /// The mark's drawn width, from the asset's design size.
        static let markWidth: CGFloat = 150
        static let verticalInset: CGFloat = 4
    }

    var body: some View {
        let markSize = CGSize(
            width: Constants.markWidth,
            height: cellSize - Constants.verticalInset)

        AlphaIcon(assetName: Constants.asset, frameSize: markSize, color: color)
            .frame(width: cellSize, height: cellSize)
            .scaleEffect(isMirrored(rowIndex)
                ? CGSize(width: -1, height: 1)
                : CGSize(width: 1, height: 1))
    }

    private func isMirrored(_ rowIndex: Int) -> Bool {
        rowIndex.isMultiple(of: 2)
    }
}
