//
//  SplashView.swift
//  UnplashProject
//
//  Created by Rohit on 22/08/25.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false

    var body: some View {
        if isActive {
            ContentView()
        } else {
            Image("splash")
                .resizable()
                .edgesIgnoringSafeArea(.all)
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        self.isActive = true
                    }
                }
        }
    }
}
#Preview {
    SplashView()
}
