//
//  AddReceipe.swift
//  CookBook
//
//  Created by Soha Elgaly on 25/03/2026.
//

import SwiftUI
import PhotosUI
struct AddReceipe: View {
    @State var vm = AddReceipeViewModel()
    @StateObject var imageLoaderVM = ImageLoaderViewModel()
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack {
            Color.backgroundc
                .ignoresSafeArea()
            VStack(alignment: .leading) {
                Text("What's New")
                    .font(.system(size: 26,weight: .bold))
                    .padding(.top,20)
                ZStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.primaryFormEntry)
                            .frame(height:200)
                        Image(systemName: "photo.fill")
                    }
                    if let displayedReceipeImage = vm.displayedReceipeImage {
                        displayedReceipeImage
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 200)
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                            .clipped()
                    }
                }
                .onTapGesture {
                    vm.showConformationSheet = true
                }
                Text("Receipe Name")
                    .font(.system(size: 15,weight: .semibold))
                    .padding(.top)
                TextField("", text: $vm.receipeName)
                    .textFieldStyle(CapsuleTextFieldStyle())
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                Text("Preparation Time")
                    .font(.system(size: 15,weight: .semibold))
                    .padding(.top)
                Picker(selection: $vm.preparationTime) {
                    ForEach(0...120, id: \.self) { time in
                        if time % 5 == 0 {
                            Text("\(time) mins")
                                .tag(time)
                        }
                    }
                } label: {
                    Text("Prep Time")
                }
                Text("Cooking Instructions")
                    .font(.system(size: 15,weight: .semibold))
                    .padding(.top)
                TextEditor(text: $vm.instructions)
                    .frame(height: 150)
                    .background(Color.primaryFormEntry)
                    .scrollContentBackground(.hidden)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                Button {
                    Task {
                        if let imageURL = await vm.upload() {
                            vm.addRceipe(imageURL: imageURL) { success in
                                if success {
                                    dismiss()
                                }
                            }
                        }
                    }
                } label: {
                    Text("Add Receipe")
                        .frame(maxWidth: .infinity)
                    
                }.buttonStyle(PrimaryButtonStyle()).padding(.top)

                Spacer()
            }
                .padding(.horizontal)
                .photosPicker(isPresented: $vm.showLibrary, selection: $imageLoaderVM.imageSelection, matching: .images, photoLibrary: .shared())
                .onChange(of: imageLoaderVM.imageToUpload, { _, newValue in
                    if let newValue = newValue {
                        vm.displayedReceipeImage =  Image(uiImage: newValue)
                         vm.receipeImage = newValue
                    }
                })
                .confirmationDialog(
                    "Upload an image to your receipe",
                    isPresented: $vm.showConformationSheet,
                    titleVisibility: .visible)
            {
                    Button {
                        vm.showLibrary = true
                    } label: {
                        Text("Upload from Library")
                    }
                Button {
                    vm.showCamera = true
                    } label: {
                        Text("Upload from Camera")
                    }
                Button(role: .destructive) {
                    
                } label: {
                    Text("Cancel")
                }
            }.fullScreenCover(isPresented: $vm.showCamera) {
                CameraPicker { image in
                    vm.displayedReceipeImage = Image(uiImage: image)
                    vm.receipeImage = image
                }
            }
            if vm.isUploading {
                ProgressComponentView(value: $vm.uploadProgress)
            }
            if vm.isLoading {
                LoadingComponentView()
            }
        }
        .alert(vm.alertTitle, isPresented: $vm.showAlert) {
            Button {
                
            } label: {
                Text("OK")
            }

        } message: {
            Text(vm.alertMessage)
        }

    }
}

#Preview {
    AddReceipe()
}
