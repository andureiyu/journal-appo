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
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false

    var body: some Scene {
        WindowGroup {
            Group {
                if hasSeenOnboarding {
                    ContentView()
                } else {
                    OnboardingView {
                        withAnimation(.easeInOut(duration: 0.4)) {
                            hasSeenOnboarding = true
                        }
                    }
                }
            }
                .tint(.brandGreen)
                .preferredColorScheme(appearanceMode.colorScheme)
                .animation(.easeInOut(duration: 0.3), value: appearanceMode)
        }
        // Creates the on-disk store and injects the model context into the environment.
        .modelContainer(for: JournalEntry.self)
    }
}
