//
//  MediaItem.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 02.04.2026.
//

import Foundation
import SwiftData

@Model
final class MediaItem {
    @Attribute(.unique) var id: UUID
    
    var timestamp: Date

    @Attribute(.externalStorage) var imageData: Data
    
    init(imageData: Data) {
        self.id = UUID()
        self.timestamp = Date()
        self.imageData = imageData
    }
}
