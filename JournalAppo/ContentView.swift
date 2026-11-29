//
//  ContentView.swift
//  JournalAppo
//
//  Created by Michael Ninora on 11/29/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @AppStorage("appearanceMode") private var appearanceMode = AppearanceMode.system

    // Newest entries first.
    @Query(sort: \JournalEntry.dateCreated, order: .reverse)
    private var entries: [JournalEntry]

    @State private var showingNewEntry = false
    @State private var searchText = ""

    private var filteredEntries: [JournalEntry] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return entries }
        return entries.filter {
            $0.title.localizedCaseInsensitiveContains(query)
                || $0.body.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredEntries) { entry in
                    NavigationLink {
                        EntryDetailView(entry: entry)
                    } label: {
                        JournalEntryRow(entry: entry)
                    }
                    .listRowBackground(Color.cardBackground)
                }
                .onDelete(perform: delete)
            }
            .scrollContentBackground(.hidden)
            .background(Color.appBackground)
            .animation(.snappy, value: filteredEntries.map(\.persistentModelID))
            .navigationTitle("Notes")
            .searchable(text: $searchText, prompt: "Search notes")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    appearanceMenu
                }
                ToolbarItem(placement: .primaryAction) {
                    Button("New Entry", systemImage: "square.and.pencil") {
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
                        "No Notes Yet",
                        systemImage: "book.closed",
                        description: Text("Tap the compose button to write your first entry.")
                    )
                    .transition(.opacity)
                } else if filteredEntries.isEmpty {
                    ContentUnavailableView.search(text: searchText)
                }
            }
            .animation(.easeInOut, value: entries.isEmpty)
        }
    }

    private var appearanceMenu: some View {
        Menu {
            Picker("Appearance", selection: $appearanceMode) {
                ForEach(AppearanceMode.allCases) { mode in
                    Label(mode.title, systemImage: mode.systemImage).tag(mode)
                }
            }
        } label: {
            Label("Appearance", systemImage: appearanceMode.systemImage)
        }
    }

    private func delete(at offsets: IndexSet) {
        let toDelete = offsets.map { filteredEntries[$0] }
        withAnimation {
            toDelete.forEach(modelContext.delete)
        }
    }
}

/// Evernote-style note row: title, short preview, then mood and date.
struct JournalEntryRow: View {
    let entry: JournalEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(entry.title)
                .font(.headline)
                .lineLimit(1)

            if !entry.body.isEmpty {
                Text(entry.body)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            HStack(spacing: 6) {
                Image(entry.mood.iconName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                    .accessibilityHidden(true)
                Text(entry.dateCreated.formatted(date: .abbreviated, time: .shortened))
                    .font(.footnote)
                    .foregroundStyle(.tertiary)
            }
            .padding(.top, 2)
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(entry.title), feeling \(entry.mood.displayName)")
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
        .tint(.brandGreen)
        .modelContainer(container)
}
