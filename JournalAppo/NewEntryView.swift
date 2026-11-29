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
                Section("Title") {
                    TextField("Title", text: $title)
                }

                Section("How are you feeling?") {
                    HStack {
                        ForEach(Mood.allCases) { option in
                            Button {
                                mood = option
                            } label: {
                                Image(option.iconName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 40)
                                    .padding(6)
                                    .background(
                                        Circle().fill(mood == option ? Color.accentColor.opacity(0.25) : .clear)
                                    )
                            }
                            .buttonStyle(.plain)
                            .frame(maxWidth: .infinity)
                            .accessibilityLabel(option.displayName)
                            .accessibilityAddTraits(mood == option ? .isSelected : [])
                        }
                    }
                }

                Section("Entry") {
                    TextEditor(text: $text)
                        .frame(minHeight: 200)
                }
            }
            .navigationTitle("New Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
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
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
