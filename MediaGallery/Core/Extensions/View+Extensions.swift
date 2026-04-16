//
//  View+Extensions.swift
//  MediaGallery
//
//  Created by Nadira Seitkazy  on 02.04.2026.
//

import SwiftUI

extension View {
    // Удобный метод для показа алерта с переходом в настройки
    func settingsAlert(isPresented: Binding<Bool>) -> some View {
        self.alert("Access required", isPresented: isPresented) {
            Button("To Settings") {
                // Магия: открываем настройки именно нашего приложения
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Please allow access to your camera or gallery in your iPhone settings to continue.")
        }
    }
}
