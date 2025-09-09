//
//  Habit.swift
//  habit-tracking app
//
//  Created by Mohsin khan on 08/09/2025.
//

import Foundation

struct Habit : Identifiable , Codable , Equatable{
    let id : UUID
    let title : String
    let description : String
    var completionCount: Int = 0
    
    init(id : UUID = UUID() , title : String , description : String){
        self.id = id
        self.title = title
        self.description = description
    }
}
