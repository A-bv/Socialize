//
//  AlphaIcon.swift
//  Socialize
//
//  Created by Alexandre Bevilacqua on 08.05.2024.
//

import SwiftUI

/// Draws an α mark from the asset catalog, tinted and sized to fit. Defaults to
/// the filled "Alpha" mark; the background grid passes the outline variant.
struct AlphaIcon: View {
    var assetName: String = "Alpha"
    let frameSize: CGSize
    let color: Color

    var body: some View {
        Image(assetName)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .foregroundStyle(color)
            .frame(width: frameSize.width, height: frameSize.height)
    }
}

#Preview {
    AlphaIcon(frameSize: CGSize(width: 150, height: 144), color: .black)
}
