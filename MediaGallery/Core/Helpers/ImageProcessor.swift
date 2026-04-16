//
//  ImageProcessor.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 02.04.2026.
//
import UIKit

final class ImageProcessor{
    static func compressImage(_ image: UIImage, maxDimension: CGFloat = 1200) -> Data? {
        let aspectSize = image.size
        let newSize: CGSize
        
        if aspectSize.width > aspectSize.height {
            newSize = CGSize(width: maxDimension, height: maxDimension * (aspectSize.height / aspectSize.width))
        } else  {
            newSize = CGSize(width: maxDimension * (aspectSize.width / aspectSize.height), height: maxDimension)
        }
        
        let renderer = UIGraphicsImageRenderer(size: newSize)
        let resizedImage = renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
        return resizedImage.jpegData(compressionQuality: 0.7)
    }
}
