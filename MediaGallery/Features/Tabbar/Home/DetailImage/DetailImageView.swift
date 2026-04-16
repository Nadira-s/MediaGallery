//
//  DetailImageView.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 16.04.2026.
//

import SwiftUI
import SwiftData

struct DetailImageView: View {
    let item: MediaItem
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var isShowingDeleteConfirmation = false
    
    private var uiImage: UIImage? {
        UIImage(data: item.imageData)
    }
    
    var body: some View {
        VStack{
            if let uiImage = uiImage {
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }else {
                ContentUnavailableView("Loading error", systemImage: "photo")
            }
        }
        .navigationTitle("View")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar{
            ToolbarItem(placement: .topBarTrailing){
                if let uiImage = uiImage {
                    let image = Image(uiImage: uiImage)
                    ShareLink(item: image, preview: SharePreview("Photo", image: image))
                }
                
                Button(role: .destructive) {
                    isShowingDeleteConfirmation = true
                }label: {
                    Image(systemName: "trash")
                        .foregroundStyle(.red)
                }
            }
        }
        .confirmationDialog("Should I delete this photo?", isPresented: $isShowingDeleteConfirmation,titleVisibility: .visible) {
            Button("Delete", role: .destructive){
                deleteAndDismiss()
            }
            Button("Cancel", role: .cancel) {}
        }
    }
}


private extension DetailImageView {
    func deleteAndDismiss() {
        modelContext.delete(item)
        try? modelContext.save()
        dismiss()
    }
}
