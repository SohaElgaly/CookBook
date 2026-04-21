//
//  PrimaryButtonStyle.swift
//  CookBook
//
//  Created by Soha Elgaly on 31/03/2026.
//

import Foundation
import SwiftUI

struct PrimaryButtonStyle : ButtonStyle {
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(Color.black)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding(12)
            .background(
                Color.button
            )
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
