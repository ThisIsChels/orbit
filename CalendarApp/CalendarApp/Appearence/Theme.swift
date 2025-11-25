//
//  Theme.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/4/25.
//

import SwiftUI

extension Color {
    static let spaceGray = Color(hex: "#383838") // deep grey
    static let semiDeepSpaceGray = Color(hex: "#2A2A2A")
    static let deepSpaceGray = Color(hex: "#1D1D1D")
    static let moonBeige = Color(hex: "#DBD8D3") // light beige
}

// Helper initializer to use hex codes easily
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")

        var rgb: UInt64 = 0
        _ = scanner.scanHexInt64(&rgb)

        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double(rgb & 0xFF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}

// MARK: - Global App Theme
/// A ViewModifier that applies Orbit's default foreground (text/icon) and background colors.
struct AppTheme: ViewModifier {
    func body(content: Content) -> some View {
        content
            // Accent & control tint
            .tint(Color.moonBeige)
            // Background applied to containers only, not every view
            .background(Color.clear)
    }
}

extension View {
    /// Apply Orbit's default colors everywhere in a subtree.
    func applyAppTheme() -> some View { modifier(AppTheme()) }

    /// Convenience to set the app background to screen edges.
    func appBackgroundToEdges() -> some View {
        self.background(Color.spaceGray).ignoresSafeArea()
    }
    
    /// Applies the standard deep gray background used throughout Orbit.
    func orbitContainerBackground() -> some View {
        self
            .background(Color.spaceGray)
    }
}

