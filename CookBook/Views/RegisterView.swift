//
//  RegisterView.swift
//  CookBook
//
//  Created by Soha Elgaly on 23/03/2026.
//

import SwiftUI

struct RegisterView: View {
    @State var viewModel = RegisterViewModel()
    @Environment(\.dismiss) var dismiss
    @Environment(SessionManager.self) var sessionManager: SessionManager
    var body: some View {
        ZStack {
            Color.backgroundc
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                Text("Username")
                    .font(.system(size: 15,weight: .semibold))
                TextField("Username", text: $viewModel.username)
                    .textFieldStyle(AuthTextFieldStyle())
                Text("Email")
                    .font(.system(size: 15,weight: .semibold))
                TextField("Enter your email...", text: $viewModel.email)
                    .keyboardType(.emailAddress)
                    .textFieldStyle(AuthTextFieldStyle())
                Text("Password")
                    .font(.system(size: 15,weight: .semibold))
                PasswordComponentView(showPassword: $viewModel.showPassword, password: $viewModel.password)
                
                Button {
                    Task {
                        if let user = await viewModel.signUp() {
                            sessionManager.sessionState = .loggedIn
                        }
                    }
                } label: {
                    Text("Sign Up")
                }.buttonStyle(PrimaryButtonStyle())
                HStack {
                    Spacer()
                    Text("Already have an acoount?")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                    Button {
                        dismiss()
                    } label: {
                        Text("Login now")
                            .font(.system(size: 14))
                            .fontWeight(.bold)
                            .foregroundStyle(Color.button)
                    }
                    Spacer()
                }.padding(.top,15)
            }
            .padding(.horizontal, 10)
            if viewModel.isLoading {
            LoadingComponentView()
               }
        }
        .alert("Error", isPresented: $viewModel.presentAlert) {
            
        } message: {
            Text(viewModel.errorMessage)
        }

    }
}

#Preview {
    RegisterView()
        .environment(SessionManager())
}
