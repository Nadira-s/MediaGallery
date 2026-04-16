//
//  GalleryItemView.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 14.04.2026.
//

import SwiftUI

struct GalleryItemView: View {
    let imageData: Data
    
    var body: some View {
        if let uiImage = UIImage(data: imageData) {
            Image(uiImage: uiImage)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(minWidth: 0, maxWidth: .infinity)
                .aspectRatio(1,contentMode: .fit)
                .cornerRadius(12)
                .clipped()
        } else {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.secondary.opacity(0.2))
                .aspectRatio(1, contentMode: .fit)
                .overlay(Image(systemName: "photo").foregroundStyle(.secondary))
        }
    }
}
