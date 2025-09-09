//
//  HabitDetailView.swift
//  habit-tracking app
//
//  Created by Mohsin khan on 09/09/2025.
//

import Foundation
import SwiftUI

struct HabitDetailView : View{
    @ObservedObject  var store :Habitstore
    var habit : Habit
    
   var body: some View{
       NavigationStack{
           VStack(spacing : 20){
               Text(habit.description)
                   .font(.body)
                    .padding()
               Text("completed \(habit.completionCount) times")
                   .font(.body)
                    .padding()
               Button("Mark as complete"){
                   incrementhabit()
               }
               .buttonStyle(.borderedProminent)
           }
           .navigationTitle("habit detail")
       }
    }
    func incrementhabit(){
        if let index = store.habits.firstIndex(of:habit){
            var updated = habit
            updated.completionCount += 1
            store.habits[index] = updated
        }
    }
}
