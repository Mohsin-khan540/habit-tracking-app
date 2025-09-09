//
//  ContentView.swift
//  habit-tracking app
//
//  Created by Mohsin khan on 07/09/2025.
//

import SwiftUI

struct ContentView: View {
 @StateObject private var  store = Habitstore()
  @State private var showAddView = false
    var body: some View {
        NavigationStack{
            List{
                ForEach(store.habits){habit in
                    NavigationLink(
                        destination: HabitDetailView(store: store, habit: habit),
                        label: {
                            VStack(alignment: .leading) {
                                Text(habit.title)
                                    .font(.headline)
                                Text(habit.description)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    )
                    
                }
                .onDelete(perform: deleteHabit)
            }
            .navigationTitle("Habits Tracker")
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing){
                    Button{
                        showAddView = true
                    }label: {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem(placement: .navigationBarLeading){
                   EditButton()
                }
            }
            .sheet(isPresented: $showAddView){
                AddHabitView{newHabit in
                    store.habits.append(newHabit)
                }
            }
        }
    }
    func deleteHabit(at offsets: IndexSet){
        store.habits.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
