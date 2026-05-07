//
//  ProgressComponentView.swift
//  CookBook
//
//  Created by Soha Elgaly on 07/05/2026.
//

import SwiftUI

struct ProgressComponentView: View {
    @Binding var value: Float
    var body: some View {
        ZStack {
            Color.black.opacity(0.9)
            ProgressView("Uploading...", value:value, total: 1)
                .fontWeight(.bold)
                .foregroundStyle(Color.button)
                .tint(Color.loading)
                .padding(.horizontal)
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ProgressComponentView(value: .constant(0.5))
}
