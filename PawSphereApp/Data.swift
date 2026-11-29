//
//  Data.swift
//  PawSphereApp
//
//  Created by Maryam Ahmad on 29/11/2026.
//

import SwiftUI
import SwiftData
import Foundation
import MapKit


@Model
class User{
    var email: String
    var username: String
    var password: String
    init(email: String, username: String, password: String) {
        self.email = email
        self.username = username
        self.password = password
    }
}


@Model
class Pet{
    var id: UUID
    var petName: String
    var petType: String
    var gender: String
    var petBreed: String
    var petAge: Int
    var petWeight: Double
    var petDescription: String
    init(id: UUID, petName: String, petType: String, gender: String, petBreed: String, petAge: Int, petWeight: Double, petDescription: String) {
        self.id = UUID()
        self.petName = petName
        self.petType = petType
        self.gender = gender
        self.petBreed = petBreed
        self.petAge = petAge
        self.petWeight = petWeight
        self.petDescription = petDescription
    }
}

@Model
class HealthRecord {
    var id: UUID
    var pet: Pet
    var recordType: String
    var recordTitle: String
    var recordDate: Date
    var reminderDate: Date
    var notes: String
    
    init(id: UUID, pet: Pet, recordType: String, recordTitle: String, recordDate: Date, reminderDate: Date, notes: String) {
        self.id = UUID()
        self.pet = pet
        self.recordType = recordType
        self.recordTitle = recordTitle
        self.recordDate = recordDate
        self.reminderDate = reminderDate
        self.notes = notes
    }
    
}

@Model
class Nutrition {
    var id: UUID
    var pet: Pet
    var mealname : String
    var mealTime : Date
    var foodType : String
    var feedingNotes : String
    init(id: UUID, pet: Pet, mealname: String, mealTime: Date, foodType: String, feedingNotes: String) {
        self.id = UUID()
        self.pet = pet
        self.mealname = mealname
        self.mealTime = mealTime
        self.foodType = foodType
        self.feedingNotes = feedingNotes
    }
    
}
