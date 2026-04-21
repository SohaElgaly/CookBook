//
//  RegisterViewModel.swift
//  CookBook
//
//  Created by Soha Elgaly on 23/03/2026.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

@Observable
class RegisterViewModel {
     var email = ""
     var password = ""
     var username = ""
     var showPassword = false
     var isLoading = false
     //var confirmPassword: String = ""
     var errorMessage = ""
     var presentAlert = false
 
    func signUp() async -> User? {
        
        guard validateUsername() else {
            errorMessage = "Username must be between 3 and 25 characters"
            presentAlert = true
            return nil
        }
        isLoading = true
        guard let usernameDocuments = try? await Firestore.firestore().collection("users").whereField("username", isEqualTo: username).getDocuments() else {
            errorMessage = "something went wrong, please try again later"
            presentAlert = true
            isLoading = false
            return nil
        }
        guard usernameDocuments.documents.count == 0 else {
            errorMessage = "Username is already taken"
            presentAlert = true
            isLoading = false
            return nil
        }
        do {
           
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            let userId =  result.user.uid
            let user = User(id: userId, username: username, email: email)
            try Firestore.firestore().collection("users").document(userId).setData(from: user)
            isLoading = false
            return user
        } catch  {
             errorMessage = "Sign Up Failed"
            let nsError = error as NSError
            if let authErrorCode = AuthErrorCode(rawValue: nsError.code) {
                switch authErrorCode {
                case .emailAlreadyInUse:
                    errorMessage = "Email is already in use"
                case .invalidEmail:
                    errorMessage = "Invalid Email"
                case .weakPassword:
                    errorMessage = "Weak Password"
                default:
                  break
                }
            }
            isLoading = false
            presentAlert = true
            return nil
        }
    }
    
    func validateUsername() -> Bool {
        return username.count >= 3 && username.count < 25
    }
}

    

//     var isValid: Bool {
//        !email.isEmpty &&
//        !password.isEmpty &&
//        !confirmPassword.isEmpty &&
//        password == confirmPassword &&
//        password.count >= 6 &&
//        isValidPassword(password)
//     }
//
//func isValidPassword(_ password: String) -> Bool {
//    let pattern = "^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#$%^&*(),.?\":{}|<>]).{6,}$"
//    return password.range(of: pattern, options: .regularExpression) != nil
////}
//guard isValid else {
//    if password != confirmPassword {
//        errorMessage = "Passwords do not match"
//    } else if !isValidPassword(password) {
//        errorMessage = "Password must contain capital letter, number and symbol"
//    } else {
//        errorMessage = "Please fill all fields"
//    }
//    return
//}
//Text("Confirm Password")
//    .font(.system(size: 15,weight: .semibold))
//PasswordComponentView(showPassword: $viewModel.showPassword, password: $viewModel.confirmPassword)
