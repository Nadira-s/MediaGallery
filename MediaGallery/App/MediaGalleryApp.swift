//
//  MediaGalleryApp.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 27.03.2026.
//

import SwiftUI
import SwiftData

@main
struct MediaGalleryApp: App {
    var body: some Scene {
        WindowGroup {
            SessionView()
        }
        .modelContainer(for: MediaItem.self)
    }
}
