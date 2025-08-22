//
//  UnplashModel.swift
//  UnplashProject
//
//  Created by Rohit on 22/08/25.
//

import Foundation

struct UnsplashImage: Codable, Identifiable {
    let id: String
    let urls: ImageURLs
    let user: User
    
    struct ImageURLs: Codable {
        let small: String
        let full: String
    }
    
    struct User: Codable {
        let name: String
    }
}

struct UnsplashResponse: Codable {
    let results: [UnsplashImage]
}
