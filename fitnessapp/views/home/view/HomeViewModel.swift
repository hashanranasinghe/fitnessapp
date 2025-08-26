//
//  HomeViewModel.swift
//  fitnessapp
//
//  Created by Hashan Ranasinghe on 2025-08-26.
//

import SwiftUI

class HomeViewModel: ObservableObject {
    var caloriesBurned: Int = 123
    var active: Int = 52
    var stand: Int=8
    
    let columns: [GridItem] = Array(
        repeating: GridItem(
            .flexible()
        ),
        count: 2
    )
    var mockData = [
        ActivityCardData(
            title: "Today Steps",
            subtitle: "Goal 10,000",
            color: .blue,
            image: "figure.run",
            value: "12,123"
        ),
        ActivityCardData(
            title: "Today",
            subtitle: "Goal 10,000",
            color: .red,
            image: "figure.run",
            value: "800"
        ),
        ActivityCardData(
            title: "Today Steps",
            subtitle: "Goal 10,000",
            color: .green,
            image: "figure.run",
            value: "9,812"
        ),
        ActivityCardData(
            title: "Today Steps",
            subtitle: "Goal 10,000",
            color: .yellow,
            image: "figure.run",
            value: "55,123"
        ),
    ]
    
    var mockWorkoutData: [Workout] = [
        Workout(
            id: 1,
            title: "Running",
            image: "figure.run",
            duration: "47 min",
            color: .blue,
            date: "August 26, 2025",
            calories: "500 kCal"
        ),
        Workout(
            id: 5,
            title: "Running",
            image: "figure.run",
            duration: "47 min",
            color: .blue,
            date: "August 26, 2025",
            calories: "500 kCal"
        ),
        Workout(
            id: 2,
            title: "Running",
            image: "figure.run",
            duration: "47 min",
            color: .blue,
            date: "August 26, 2025",
            calories: "500 kCal"
        )
        ,
        Workout(
            id: 3,
            title: "Running",
            image: "figure.run",
            duration: "47 min",
            color: .blue,
            date: "August 26, 2025",
            calories: "500 kCal"
        )
        ,
        Workout(
            id: 4,
            title: "Running",
            image: "figure.run",
            duration: "47 min",
            color: .blue,
            date: "August 26, 2025",
            calories: "500 kCal"
        )
        
    ]
}

