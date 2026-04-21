//
//  LoginView.swift
//  CookBook
//
//  Created by Soha Elgaly on 01/03/2026.
//

import SwiftUI

struct LoginView: View {
    @Environment(SessionManager.self) var sessionManager: SessionManager
    @State var viewModel = LoginViewModel()
    var body: some View {
        ZStack {
            Color.backgroundc
                .ignoresSafeArea()
            VStack(alignment:.leading, spacing: 5) {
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
                        if let user =  await viewModel.login() {
                            sessionManager.currentUser = user
                            sessionManager.sessionState = .loggedIn
                        }
                    }
                    
                } label: {
                    Text("Sign In")
                }.buttonStyle(PrimaryButtonStyle())
                HStack {
                    Spacer()
                    Text("Don't have an account?")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                    Button {
                        viewModel.presentRegisterView = true
                    } label: {
                        Text("Register")
                            .font(.system(size: 14))
                            .fontWeight(.bold)
                            .foregroundStyle(Color.button)
                    }
                    Spacer()
                }.padding(.top,15)
                
            }
            .padding()
            .fullScreenCover(isPresented: $viewModel.presentRegisterView) {
                RegisterView()
            }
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
    LoginView()
        .environment(SessionManager())
}
