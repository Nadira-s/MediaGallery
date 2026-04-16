//
//  CropViewControllerWrapper.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 15.04.2026.
//

import SwiftUI
import Mantis

struct CropViewControllerWrapper: UIViewControllerRepresentable{
    let image: UIImage
    let onCrop: (UIImage) -> Void
    @Environment(\.dismiss) private var dismiss
    
    func makeUIViewController(context: Context) -> some UIViewController {
        var config = Mantis.Config()
        config.presetFixedRatioType = .alwaysUsingOnePresetFixedRatio(ratio: 1.0)
        
        let cropViewontroller = Mantis.cropViewController(image: image, config: config)
        cropViewontroller.delegate = context.coordinator
        return cropViewontroller
    }
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
    class Coordinator: CropViewControllerDelegate{
        var parent: CropViewControllerWrapper
        
        init(parent: CropViewControllerWrapper) {
            self.parent = parent
        }
        
        func cropViewControllerDidCrop(_ cropViewController: CropViewController, cropped: UIImage, transformation: Transformation, cropInfo: CropInfo) {
            parent.onCrop(cropped)
            parent.dismiss()
        }
        func cropViewControllerDidCancel(_ cropViewController: CropViewController, original: UIImage) {
            parent.dismiss()
        }
        
        func cropViewControllerDidFailToCrop(_ cropViewController: CropViewController, original: UIImage) {}
        func cropViewControllerDidBeginResize(_ cropViewController: CropViewController) {}
        func cropViewControllerDidEndResize(_ cropViewController: CropViewController, original: UIImage, cropInfo: CropInfo) {}
    }
}
