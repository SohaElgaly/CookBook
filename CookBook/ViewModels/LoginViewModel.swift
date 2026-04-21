//
//  LoginViewModel.swift
//  CookBook
//
//  Created by Soha Elgaly on 23/03/2026.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

@Observable
class LoginViewModel {
    
     var presentRegisterView = false
     var email = ""
     var password = ""
     var showPassword = false
     var errorMessage = ""
     var presentAlert = false
     var isLoading = false
    func login() async -> User? {
        isLoading = true
        do {
         
            let loggedInUser = try await Auth.auth().signIn(withEmail: email, password: password)
            let userId = loggedInUser.user.uid
          let user = try await Firestore.firestore().collection("users").document(userId).getDocument(as: User.self)
            isLoading = false
            return user
        } catch {
            isLoading = false
            errorMessage = "Login Failed"
           let nsError = error as NSError
            if let authErrorCode = AuthErrorCode(rawValue: nsError.code) {
                switch authErrorCode {
                case .wrongPassword:
                    errorMessage = "Wrong Password"
                case .invalidEmail:
                    errorMessage = "Invalid Email"
                case .userNotFound:
                    errorMessage = "User Not Found"
                default:
                    break
                }
            }
            presentAlert = true
            return nil
        }
    }
}
