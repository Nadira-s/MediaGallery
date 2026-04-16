//
//  GalleryViewModel.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 02.04.2026.
//

import SwiftUI
import Mantis
import SwiftData
import Photos

@Observable
final class GalleryViewModel {
    
    var isShowingImagePicker = false
    var isShowingCamera = false
    var isShowingCropper = false
    var isShowingPermissionAlert = false
    
    var selectedImage: UIImage?
    var imageToCrop: UIImage?
    
    private let permissionService = PermissionService()
     
    @MainActor
    func handleSourceSelection(source: PickerSourceType) async {
        let status: PermissionStatus
        
        if source == .camera {
            status  = await permissionService.checkCameraPermission()
            
        }else {
            status = await permissionService.checkPhotoLibraryPermission()
        }
        
        if status == .authorized {
            if source == .camera{
                isShowingCamera = true
            }else {
                isShowingImagePicker = true
            }
            
        }else if status == .denied {
            isShowingPermissionAlert = true
        }
        
    }
    
    @MainActor
    func deleteItem(_ item: MediaItem, context: ModelContext) {
        context.delete(item)
        do {
            try context.save()
        }catch {
            print("Error during deletion: \(error.localizedDescription)" )
        }
    }
    
    func saveImage(_ image: UIImage, to context: ModelContext) {
        Task.detached(priority: .userInitiated) {
            guard let  imageData = ImageProcessor.compressImage(image) else { return}
            
            let newItem = MediaItem(imageData: imageData)
            
            await MainActor.run {
                context.insert(newItem)
                
                try? context.save()
            }
        }
    }
}
