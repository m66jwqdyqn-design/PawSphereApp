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

@Model
class CareReminder{
    var id: UUID
    var pet: Pet
    var reminderTitle: String
    var reminderDate: Date
    var isCompleted: Bool
    
    init(id: UUID, pet: Pet, reminderTitle: String, reminderDate: Date, isCompleted: Bool) {
        self.id = UUID()
        self.pet = pet
        self.reminderTitle = reminderTitle
        self.reminderDate = reminderDate
        self.isCompleted = false
    }
}

@Model
class Service{
    var id: UUID
    var serviceName: String
    var serviceCategory: String
    var serviceDescription: String
    var servicePrice: Double
    var serviceDuration: Int
    var serviceIncludes : String
    
    init(id: UUID, serviceName: String, serviceCategory: String, serviceDescription: String, servicePrice: Double, serviceDuration: Int, serviceIncludes: String) {
        self.id = UUID()
        self.serviceName = serviceName
        self.serviceCategory = serviceCategory
        self.serviceDescription = serviceDescription
        self.servicePrice = servicePrice
        self.serviceDuration = serviceDuration
        self.serviceIncludes = serviceIncludes
    }
}

@Model
class Product{
    var id: UUID
    var productName: String
    var productCategory: String
    var productPrice: Double
    var productDescription: String
    var productSize: String
    var productImage: String
    var isAvailable: Bool
    
    init(id: UUID, productName: String, productCategory: String, productPrice: Double, productDescription: String, productSize: String, productImage: String, isAvailable: Bool) {
        self.id = UUID()
        self.productName = productName
        self.productCategory = productCategory
        self.productPrice = productPrice
        self.productDescription = productDescription
        self.productSize = productSize
        self.productImage = productImage
        self.isAvailable = isAvailable
    }

}
