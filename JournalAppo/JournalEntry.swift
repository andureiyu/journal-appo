//
//  JournalEntry.swift
//  JournalAppo
//

import Foundation
import SwiftData

/// The set of moods an entry can be tagged with.
enum Mood: String, Codable, CaseIterable, Identifiable {
    case happy
    case calm
    case neutral
    case sad
    case angry

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .happy: "😄"
        case .calm: "😌"
        case .neutral: "😐"
        case .sad: "😢"
        case .angry: "😠"
        }
    }

    /// Name of the SVG image set in the asset catalog.
    var iconName: String { "mood_\(rawValue)" }

    var displayName: String { rawValue.capitalized }
}

@Model
final class JournalEntry {
    var title: String
    var body: String
    var dateCreated: Date
    var mood: Mood

    init(title: String, body: String, dateCreated: Date = .now, mood: Mood = .neutral) {
        self.title = title
        self.body = body
        self.dateCreated = dateCreated
        self.mood = mood
    }
}
