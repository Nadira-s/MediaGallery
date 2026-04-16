//
//  PermissionService.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 02.04.2026.
//

import Foundation
import Photos
import AVFoundation

enum PermissionStatus {
    case authorized
    case denied
    case notDetermined
}

final class PermissionService {
    func checkCameraPermission() async -> PermissionStatus {
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        
        switch status {
        case .authorized:
            return .authorized
        case .denied, .restricted:
            return .denied
        case .notDetermined:
            let granted  = await AVCaptureDevice.requestAccess(for: .video)
            return granted ? .authorized : .denied
        @unknown default:
            return .denied
        }
    }
    
    func checkPhotoLibraryPermission() async -> PermissionStatus {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        
        switch status {
        case .authorized, .limited:
            return .authorized
        case .denied, .restricted:
            return .denied
        case .notDetermined:
            let result = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
            return (result == .authorized || result == .limited) ? .authorized : .denied
        @unknown  default:
            return .denied
        }
    }
    
}
