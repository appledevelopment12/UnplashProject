//
//  ContentView.swift
//  UnplashProject
//
//  Created by Rohit on 22/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var images: [UnsplashImage] = []
    @State private var selectedImage: UnsplashImage?
    @State private var searchText: String = ""
    
    private let service = UnsplashService()
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        NavigationView {
            VStack {
                Text("")
                HStack {
                    TextField("Search images...", text: $searchText, onCommit: {
                        fetchImages(query: searchText)
                    })
                    .padding(.horizontal, 20)
                }
            
                .frame(height: 50)
                .background(Color(.white))
                .cornerRadius(25)
                .shadow(radius: 5)
                .padding(.horizontal, 20)


                ScrollView {
                                        LazyVGrid(columns: columns, spacing: 10) {
                                            ForEach(images) { image in
                                                NavigationLink(destination: FullScreenImageView(image: image)) {
                                                    URLImageView(urlString: image.urls.small)
                                                        .frame(height: 150)
                                                        .cornerRadius(10)
                                                }
                                            }
                                        }
                                        .padding()
                    
                }
                .hideKeyboardOnTap()

            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                    ToolbarItem(placement: .principal) {
                        HStack {
                            Text("Unsplash Gallery")
                                .font(.system(size: 25))
                                .fontWeight(.bold)
                                .padding(.top, 15)
                            Spacer()
                        }
                    }
                }
                .onAppear {
                    fetchImages()
                }
                .sheet(item: $selectedImage) { image in
                    FullScreenImageView(image: image)
                }
        }
    }
    
    private func fetchImages(query: String = "nature") {
        service.fetchImages(query: query) { fetched in
            self.images = fetched
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
