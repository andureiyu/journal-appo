//
//  MoodPicker.swift
//  JournalAppo
//

import SwiftUI

/// A row of mood icons; the tapped one becomes the selection.
struct MoodPicker: View {
    @Binding var selection: Mood

    var body: some View {
        HStack {
            ForEach(Mood.allCases) { option in
                let isSelected = selection == option
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.65)) {
                        selection = option
                    }
                } label: {
                    Image(option.iconName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 36, height: 36)
                        .padding(6)
                        .background(
                            Circle().fill(isSelected ? Color.brandGreen.opacity(0.2) : .clear)
                        )
                        .overlay(
                            Circle().strokeBorder(isSelected ? Color.brandGreen : .clear, lineWidth: 1.5)
                        )
                        .scaleEffect(isSelected ? 1.1 : 1)
                        .opacity(isSelected ? 1 : 0.7)
                }
                .buttonStyle(.plain)
                .frame(maxWidth: .infinity)
                .accessibilityLabel(option.displayName)
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .sensoryFeedback(.selection, trigger: selection)
    }
}
