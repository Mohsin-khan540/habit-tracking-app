//
//  Habits-Store.swift
//  habit-tracking app
//
//  Created by Mohsin khan on 08/09/2025.
//

import Foundation

class Habitstore : ObservableObject {
    @Published var habits: [Habit] = []{
        didSet{
           saveHabits()
        }
    }
    private let habitskey = "saveHabits"
    
    init() {
            loadHabits()
        }
        
    
    func saveHabits(){
        if let encode = try? JSONEncoder().encode(habits){
            UserDefaults.standard.set(encode, forKey: habitskey)
        }
    }
    func loadHabits(){
       if let data = UserDefaults.standard.data(forKey: habitskey){
            if let decode = try? JSONDecoder().decode([Habit].self, from: data){
               habits = decode
           }
        }
    }
}
