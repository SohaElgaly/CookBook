//
//  CameraPicker.swift
//  CookBook
//
//  Created by Soha Elgaly on 21/04/2026.
//

import Foundation
import SwiftUI


struct CameraPicker: UIViewControllerRepresentable {
    
    var action: (UIImage) -> Void
    @Environment(\.dismiss) var dismiss
    
    
    func makeUIViewController(context: Context) -> some UIViewController {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .camera
        imagePicker.allowsEditing = true
        imagePicker.cameraFlashMode = .auto
        imagePicker.delegate = context.coordinator
        return imagePicker
    }
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        
    }
    func makeCoordinator() -> Coordinator {
        return Coordinator(self)
    }
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        
        var parent : CameraPicker
        
        init(_ parent: CameraPicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            
            if let image = info[.editedImage] as? UIImage {
                parent.action(image)
            }
            parent.dismiss()
        }
    }
}
