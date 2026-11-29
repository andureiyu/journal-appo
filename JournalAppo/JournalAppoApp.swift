//
//  JournalAppoApp.swift
//  JournalAppo
//
//  Created by Michael Ninora on 11/29/26.
//

import SwiftUI
import SwiftData

@main
struct JournalAppoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // Creates the on-disk store and injects the model context into the environment.
        .modelContainer(for: JournalEntry.self)
    }
}
