//
//  AuthTextFieldStyle.swift
//  CookBook
//
//  Created by Soha Elgaly on 23/03/2026.
//

import Foundation
import SwiftUI


struct AuthTextFieldStyle : TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        VStack {
            configuration
                .font(.system(size: 14))
            Divider()
                .frame(height: 1)
                .background(Color.border)
                .padding(.bottom, 15)
        }
    }
    
    
}
