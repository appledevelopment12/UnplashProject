//
//  URLImageView.swift
//  UnplashProject
//
//  Created by Rohit on 22/08/25.


import SwiftUI

struct URLImageView: View {
    @StateObject private var loader = ImageLoader()
    let urlString: String
    
    var body: some View {
        Group {
            if let image = loader.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Color.gray.opacity(0.3)
            }
        }
        .onAppear {
            loader.load(from: urlString)
        }
    }
}

struct URLImageView_Previews: PreviewProvider {
    static var previews: some View {
        URLImageView(urlString: "https://images.unsplash.com/photo-1682685794504-d63d5e97f8e7")
            .frame(width: 150, height: 150)
    }
}
