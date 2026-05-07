//
//  AddReceipeViewModel.swift
//  CookBook
//
//  Created by Soha Elgaly on 01/04/2026.
//

import Foundation
import SwiftUI
import FirebaseStorage
import FirebaseAuth

@Observable
class AddReceipeViewModel {
    
    var receipeName  = ""
    var preparationTime = 0
    var instructions = ""
    var showConformationSheet = false
    var showLibrary = false
    var displayedReceipeImage: Image?
    var receipeImage: UIImage?
    var showCamera = false
    var uploadProgress:Float = 0
    var isUploading = false
    
    func upload() async {
        guard let userId = Auth.auth().currentUser?.uid else {return}
        guard let receipeImage = receipeImage,
        let imageData = receipeImage.jpegData(compressionQuality: 0.75)
        else {return}
        
        let imageId = UUID().uuidString.lowercased().replacingOccurrences(of: "-", with: "_")
        let imageName = "\(imageId).jpg"
        let imagePath = "images/\(userId)/\(imageName)"
        let storageRef = Storage.storage().reference(withPath: imagePath)
        
        let metaData = StorageMetadata()
        metaData.contentType = "image/jpg"
        isUploading = true
        do {
           let _ = try await storageRef.putDataAsync(imageData, metadata: metaData) { progress in
            if let progress = progress {
               let percentComplete = Float(progress.completedUnitCount / progress.totalUnitCount)
               self.uploadProgress = percentComplete
            }
            
        }
        isUploading = false
    } catch {
        isUploading = false
    }
        
    }
}
