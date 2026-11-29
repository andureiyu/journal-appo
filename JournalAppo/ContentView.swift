//
//  ContentView.swift
//  JournalAppo
//
//  Created by Michael Ninora on 11/29/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    // Newest entries first.
    @Query(sort: \JournalEntry.dateCreated, order: .reverse)
    private var entries: [JournalEntry]

    @State private var showingNewEntry = false

    var body: some View {
        NavigationStack {
            List(entries) { entry in
                JournalEntryRow(entry: entry)
            }
            .navigationTitle("Journal")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button("New Entry", systemImage: "plus") {
                        showingNewEntry = true
                    }
                }
            }
            .sheet(isPresented: $showingNewEntry) {
                NewEntryView()
            }
            .overlay {
                if entries.isEmpty {
                    ContentUnavailableView(
                        "No Entries Yet",
                        systemImage: "book.closed",
                        description: Text("Your journal entries will appear here.")
                    )
                }
            }
        }
    }
}

struct JournalEntryRow: View {
    let entry: JournalEntry

    var body: some View {
        HStack(spacing: 12) {
            Image(entry.mood.iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 32, height: 32)
                .accessibilityLabel(entry.mood.displayName)

            VStack(alignment: .leading, spacing: 2) {
                Text(entry.title)
                    .font(.headline)
                Text(entry.dateCreated.formatted(date: .abbreviated, time: .shortened))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    let container = try! ModelContainer(
        for: JournalEntry.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    container.mainContext.insert(JournalEntry(title: "A quiet morning", body: "Coffee and a walk.", dateCreated: .now, mood: .calm))
    container.mainContext.insert(JournalEntry(title: "Rough day at work", body: "Too many meetings.", dateCreated: .now.addingTimeInterval(-86_400), mood: .sad))
    container.mainContext.insert(JournalEntry(title: "Finished the project", body: "Shipped it!", dateCreated: .now.addingTimeInterval(-172_800), mood: .happy))
    return ContentView()
        .modelContainer(container)
}
