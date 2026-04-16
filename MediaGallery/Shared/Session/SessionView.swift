//
//  SessionView.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 15.04.2026.
//
import SwiftUI

struct SessionView: View {
    var body: some View {
        NavigationStack{
            GalleryView()
                .navigationDestination(for: MediaItem.self) {item in
                    DetailImageView(item: item)
                }
        }
    }
}
