//
//  SessionManager.swift
//  CookBook
//
//  Created by Soha Elgaly on 23/03/2026.
//

import Foundation
import FirebaseAuth
import FirebaseCore
@Observable
class SessionManager {
     var sessionState: SessionState = .loggedOut
     var currentUser : User?
    
    init() {
        if FirebaseApp.allApps == nil {
            FirebaseApp.configure()
        }
        sessionState =  Auth.auth().currentUser != nil ?  .loggedIn : .loggedOut
    }
}
