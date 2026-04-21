//
//  CapsuleTextFieldStyle.swift
//  CookBook
//
//  Created by Soha Elgaly on 26/03/2026.
//

import Foundation
import SwiftUI

struct CapsuleTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding()
            .background(
               Capsule()
                .fill(Color.primaryFormEntry)
            )
    }
}
