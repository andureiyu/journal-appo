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
    @AppStorage("appearanceMode") private var appearanceMode = AppearanceMode.system

    var body: some Scene {
        WindowGroup {
            ContentView()
                .tint(.brandGreen)
                .preferredColorScheme(appearanceMode.colorScheme)
                .animation(.easeInOut(duration: 0.3), value: appearanceMode)
        }
        // Creates the on-disk store and injects the model context into the environment.
        .modelContainer(for: JournalEntry.self)
    }
}
