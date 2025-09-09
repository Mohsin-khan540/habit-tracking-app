//
//  AddHabitView.swift
//  habit-tracking app
//
//  Created by Mohsin khan on 07/09/2025.
//

import SwiftUI

struct AddHabitView: View {
    @Environment(\.dismiss) var dismiss
    @State private var title = ""
    @State private var description = ""
    var onSave: (Habit) -> Void
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Habit Title")
                    .font(.headline)
                TextField("Enter Habit Title", text: $title)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
                Text("Habit Description")
                    .font(.headline)
                TextEditor(text: $description)
                    .frame(height: 150)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
            }
            .padding()
            Spacer()
            .navigationTitle("Add New Habit")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let habit = Habit(title: title, description: description)
                        onSave(habit)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                    .disabled(description.isEmpty)
                    .opacity(title.isEmpty ? 0.5 : 1.0)
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .foregroundStyle(.red)
                }
            }
        }
    }
}

#Preview {
    AddHabitView { _ in }
}
