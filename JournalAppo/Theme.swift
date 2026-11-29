//
//  Theme.swift
//  JournalAppo
//

import SwiftUI
import UIKit

/// Evernote-inspired palette. Every color adapts to light and dark mode.
extension Color {
    /// Evernote-style green used as the app-wide accent.
    static let brandGreen = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.20, green: 0.80, blue: 0.40, alpha: 1)
            : UIColor(red: 0.00, green: 0.66, blue: 0.18, alpha: 1)
    })

    /// Screen background behind lists and cards.
    static let appBackground = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.07, green: 0.08, blue: 0.07, alpha: 1)
            : UIColor(red: 0.95, green: 0.96, blue: 0.95, alpha: 1)
    })

    /// Note card / grouped row background.
    static let cardBackground = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.12, green: 0.13, blue: 0.12, alpha: 1)
            : .white
    })
}

/// User-selectable appearance, stored in `@AppStorage`.
enum AppearanceMode: String, CaseIterable, Identifiable {
    case system, light, dark

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: "System"
        case .light: "Light"
        case .dark: "Dark"
        }
    }

    var systemImage: String {
        switch self {
        case .system: "circle.lefthalf.filled"
        case .light: "sun.max"
        case .dark: "moon"
        }
    }

    /// `nil` follows the device setting.
    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}
