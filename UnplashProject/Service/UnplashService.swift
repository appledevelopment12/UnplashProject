//
//  UnplashService.swift
//  UnplashProject
//
//  Created by Rohit on 22/08/25.
//

import Foundation

class UnsplashService {
    private let accessKey = "XRt_kUNgG6fbmg69kdCasit-6lslAzZexzpUf07geEU"
    
    func fetchImages(query: String = "nature", completion: @escaping ([UnsplashImage]) -> Void) {
        let urlString = "https://api.unsplash.com/search/photos?query=\(query)&client_id=\(accessKey)&per_page=30"
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else { return }
            do {
                let response = try JSONDecoder().decode(UnsplashResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(response.results)
                }
            } catch {
                print("Decoding error:", error)
            }
        }.resume()
    }
}
