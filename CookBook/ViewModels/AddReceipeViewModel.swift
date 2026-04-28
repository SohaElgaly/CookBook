//
//  AddReceipeViewModel.swift
//  CookBook
//
//  Created by Soha Elgaly on 01/04/2026.
//

import Foundation
import SwiftUI
@Observable
class AddReceipeViewModel {
    
    var receipeName  = ""
    var preparationTime = 0
    var instructions = ""
    var showConformationSheet = false
    var showLibrary = false
    var displayedReceipeImage: Image?
    var showCamera = false
}
