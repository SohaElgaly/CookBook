//
//  PasswordComponentView.swift
//  CookBook
//
//  Created by Soha Elgaly on 23/03/2026.
//

import SwiftUI

struct PasswordComponentView: View {
    @Binding var showPassword: Bool
    @Binding var password: String
    var body: some View {
        if showPassword {
            TextField("Password", text: $password)
                .textFieldStyle(AuthTextFieldStyle())
                .overlay(alignment: .trailing) {
                    Button {
                        showPassword = false
                    } label: {
                        Image(systemName: "eye")
                            .foregroundStyle(Color.button)
                            .padding(.bottom)
                    }

                }
        } else {
        SecureField("Password", text: $password)
                .textFieldStyle(AuthTextFieldStyle())
                .overlay(alignment: .trailing) {
                    Button {
                        showPassword = true
                    } label: {
                        Image(systemName: "eye.slash")
                            .foregroundStyle(Color.button)
                            .padding(.bottom)
                    }

                }
           
    }
    }
}

#Preview {
    PasswordComponentView(showPassword: .constant(false), password: .constant(""))
}
