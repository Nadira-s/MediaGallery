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
    @StateObject private var sessionManager = AppSessionManager()
    var body: some Scene {
        WindowGroup {
            SessionView()
                .environmentObject(sessionManager)
                .modelContainer(for: MediaItem.self)
        }
    }
}
