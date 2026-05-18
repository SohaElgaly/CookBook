//
//  HomeView.swift
//  CookBook
//
//  Created by Soha Elgaly on 01/03/2026.
//

import SwiftUI

struct HomeView: View {
    @Environment(SessionManager.self) var sessionManager: SessionManager
    @State var vm = HomeViewModel()
    
    fileprivate func ReceipeRow(receipe: Receipe) -> some View {
        VStack(alignment: .leading) {
            AsyncImage(url: URL(string: receipe.image)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: itemWidth,height: itemHeight)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .clipped()
            } placeholder: {
                VStack {
                    ProgressView()
                        .frame(width: itemWidth,height: itemHeight)
                }
            }

           
            Text(receipe.name)
                .lineLimit(1)
                .font(.system(size: 15,weight: .semibold))
                .foregroundStyle(Color.black)
        }
    }
    let columns = [
        GridItem(.flexible(),spacing: 10),
        GridItem(.flexible(),spacing: 10),
        GridItem(.flexible(),spacing: 10)
    ]
    let padding : CGFloat = 10
    let spacing : CGFloat = 10
    var itemWidth: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        return (screenWidth - (spacing * 2) - (padding * 2)) / 3
    }
    var itemHeight : CGFloat {
        return CGFloat(1.5) * itemWidth
    }
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color.backgroundc
                    .ignoresSafeArea()
                VStack {
                   ScrollView {
                    LazyVGrid(columns: columns) {
                        ForEach(vm.receipes){ receipe in
                            ReceipeRow(receipe: receipe)
                        }}
                    //                    HStack(spacing: spacing) {
                    //                        ForEach(0...2, id:\.self) { receipe in
                    //                            NavigationLink {
                    //                                ReceipeDetail(receipe: Receipe.mockReceipes[receipe])
                    //                            } label: {
                    //                                ReceipeRow(receipe: Receipe.mockReceipes[receipe])
                    //                            }
                    //                        }
                    //                    }
                    .padding(padding)
                }
                    Spacer()
                    Button {
                        vm.showAddReceipeView = true
                    } label: {
                        Text("Add Receipe")
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .padding(.horizontal)
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            vm.showSignOutAlert = true
                        } label: {
                            Image(systemName: "gearshape.fill")
                                .foregroundStyle(Color.button)
                        }
                        
                    }
                }
                .alert("Are you sure you would like to sign out?", isPresented: $vm.showSignOutAlert) {
                    
                    Button("Sign Out", role: .destructive) {
                        if vm.signOut() {
                            sessionManager.sessionState = .loggedOut
                        }
                    }
                    Button("Cancel", role: .cancel) {
                        
                    }
                }
            }

        }
        .task {
            await vm.fetchReceipes()
        }
        .sheet(isPresented: $vm.showAddReceipeView) {
            AddReceipe()
        }
    }
}

#Preview {
    HomeView()
        .environment(SessionManager())
}

