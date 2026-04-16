//
//  AppSesionManager.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 16.04.2026.
//

import Combine
import SwiftUI

enum SessionState {
    case splash
    case home
}

class AppSessionManager: ObservableObject {
    @Published var sessionState: SessionState = .splash
}
