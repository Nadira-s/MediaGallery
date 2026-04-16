//
//  SessionView.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 15.04.2026.
//
import SwiftUI

struct SessionView: View {
    @EnvironmentObject var sessionManager: AppSessionManager
    var body: some View {
        switch sessionManager.sessionState {
        case .splash:
            SplashView()
            
            
        case .home:
            NavigationStack{
                GalleryView()
                    .navigationDestination(for: MediaItem.self) {item in
                        DetailImageView(item: item)
                    }
            }
        }
    }
}
