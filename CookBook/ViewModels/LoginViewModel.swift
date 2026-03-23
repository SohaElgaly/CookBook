//
//  LoginViewModel.swift
//  CookBook
//
//  Created by Soha Elgaly on 23/03/2026.
//

import Foundation
import Combine


class LoginViewModel: ObservableObject {
    
    @Published var presentRegisterView = false
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var showPassword = false
}
