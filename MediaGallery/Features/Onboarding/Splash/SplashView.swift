//
//  SplashView.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 16.04.2026.
//
import SwiftUI

struct SplashView: View {
    
    @EnvironmentObject var sessionManager: AppSessionManager
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            VStack {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.black)
                Text("Media Gallery")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation {
                    sessionManager.sessionState = .home
                }
            }
        }
    }
}
 
