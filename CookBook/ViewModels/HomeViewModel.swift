//
//  HomeViewModel.swift
//  CookBook
//
//  Created by Soha Elgaly on 24/03/2026.
//

import Foundation
import FirebaseAuth

@Observable
class HomeViewModel {
     var showSignOutAlert =  false
     var showAddReceipeView = false
    
    
    func signOut() -> Bool {
        do {
            try Auth.auth().signOut()
            return true
        } catch {
            print(error.localizedDescription)
            return false
        }
    }
}
