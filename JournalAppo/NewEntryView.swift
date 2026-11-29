//
//  NewEntryView.swift
//  JournalAppo
//

import SwiftUI
import SwiftData

struct NewEntryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var text = ""
    @State private var mood: Mood = .neutral

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Title", text: $title)
                        .font(.title3.weight(.semibold))
                }

                Section("Mood") {
                    MoodPicker(selection: $mood)
                }

                Section("Note") {
                    TextEditor(text: $text)
                        .frame(minHeight: 220)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.appBackground)
            .navigationTitle("New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .fontWeight(.semibold)
                        .disabled(!canSave)
                }
            }
        }
    }

    private func save() {
        let entry = JournalEntry(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            body: text,
            mood: mood
        )
        modelContext.insert(entry)
        dismiss()
    }
}

#Preview {
    NewEntryView()
        .tint(.brandGreen)
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
