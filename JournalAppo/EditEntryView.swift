//
//  EditEntryView.swift
//  JournalAppo
//

import SwiftUI
import SwiftData

/// Edits a copy of the entry's fields; nothing is written back until Save is tapped.
struct EditEntryView: View {
    @Environment(\.dismiss) private var dismiss

    let entry: JournalEntry

    @State private var title: String
    @State private var text: String
    @State private var mood: Mood
    @State private var date: Date

    init(entry: JournalEntry) {
        self.entry = entry
        _title = State(initialValue: entry.title)
        _text = State(initialValue: entry.body)
        _mood = State(initialValue: entry.mood)
        _date = State(initialValue: entry.dateCreated)
    }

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

                Section {
                    DatePicker("Date", selection: $date)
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
            .navigationTitle("Edit Note")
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
        entry.title = title.trimmingCharacters(in: .whitespacesAndNewlines)
        entry.body = text
        entry.mood = mood
        entry.dateCreated = date
        dismiss()
    }
}
