//
//  GalleryView.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 14.04.2026.
//

import SwiftUI
import SwiftData

struct GalleryView: View {
    @State private var viewModel = GalleryViewModel()
    @Environment(\.modelContext) private var modelContext
    
    @Query(sort: \MediaItem.timestamp, order: .reverse) private var items: [MediaItem]
    
    private let columns = [
        GridItem(.adaptive(minimum: 100), spacing: 16)
    ]
    
    var body: some View {
        Group {
            if items.isEmpty {
                emptyState
            } else {
                gridView
            }
        }
        .navigationTitle("Галерея")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                addButton
            }
        }
        .sheet(isPresented: $viewModel.isShowingImagePicker) {
            imagePicker(source: .photoLibrary)
        }
        .fullScreenCover(isPresented: $viewModel.isShowingCamera) {
            imagePicker(source: .camera)
        }
        .fullScreenCover(isPresented: $viewModel.isShowingCropper) {
            if let image = viewModel.imageToCrop {
                CropViewControllerWrapper(image: image) { croppedImage in
                    viewModel.saveImage(croppedImage, to: modelContext)
                }
                .ignoresSafeArea()
            }
        }
        .settingsAlert(isPresented: $viewModel.isShowingPermissionAlert)
    }
}

private extension GalleryView {
    var gridView: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(items) { item in
                    NavigationLink(value: item) {
                        GalleryItemView(imageData: item.imageData)
                    }
                }
            }
            .padding()
        }
    }
    
    var emptyState: some View {
        ContentUnavailableView {
            Label("The gallery is empty", systemImage: "photo.on.rectangle.angled")
        } description: {
            Text("Add your first photos using the plus button.")
        } actions: {
            addButton.buttonStyle(.borderedProminent)
        }
    }
    
    var addButton: some View {
        Menu {
            Button {
                Task { await viewModel.handleSourceSelection(source: .camera) }
            } label: {
                Label("Camera", systemImage: "camera")
            }
            Button {
                Task { await viewModel.handleSourceSelection(source: .photoLibrary) }
            } label: {
                Label("Gallery", systemImage: "photo")
            }
        } label: {
            Image(systemName: "plus.circle.fill")
                .font(.title2)
        }
    }
    
    func imagePicker(source: PickerSourceType) -> some View {
        ImagePickerService(sourceType: source) { image in
            viewModel.imageToCrop = image
            viewModel.isShowingCropper = true
        }
    }
}
