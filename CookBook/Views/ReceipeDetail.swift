//
//  ReceipeDetail.swift
//  CookBook
//
//  Created by Soha Elgaly on 24/03/2026.
//

import SwiftUI

struct ReceipeDetail: View {
    let receipe: Receipe
    var body: some View {
        ZStack {
            Color.backgroundc
                .ignoresSafeArea()
            VStack() {
                Image(receipe.image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 250)
                    .clipped()
                HStack {
                    Text(receipe.name)
                        .font(.system(size: 22,weight: .semibold))
                    Spacer()
                    Image(systemName: "clock.fill")
                        .font(.system(size: 15))
                    Text("\(receipe.time) mins")
                        .font(.system(size: 15))
                }
                .padding(.top)
                .padding(.horizontal)
                Text(receipe.instructions)
                    .font(.system(size: 15))
                    .padding(.top,10)
                    .padding(.horizontal)
                Spacer()
            }
        }
    }
}

#Preview {
    ReceipeDetail(receipe: Receipe.mockReceipes[0])
}
