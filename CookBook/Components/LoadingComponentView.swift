//
//  LoadingComponentView.swift
//  CookBook
//
//  Created by Soha Elgaly on 05/04/2026.
//

import SwiftUI

struct LoadingComponentView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
               ProgressView()
                .tint(.white)
        } .ignoresSafeArea()
    }
}

#Preview {
    LoadingComponentView()
}
