//
//  WorkoutCard.swift
//  fitnessapp
//
//  Created by Hashan Ranasinghe on 2025-08-26.
//

import SwiftUI

struct Workout : Hashable, Identifiable{
    let id : Int
    let title: String
    let image: String
    let duration: String
    let color: Color
    let date: String
    let calories: String
}

struct WorkoutCard: View {
    @State var workout: Workout
    var body: some View {
        HStack {
            VStack{
              
                    Image(
                        systemName: workout.image
                    )
                    .resizable()
                    .frame(
                        width: 50,
                        height: 50
                    )
                    .foregroundColor(
                        workout.color
                    )
                    .padding()
                    .background(
                        Color(
                            .systemGray6
                        )
                    )
                    .cornerRadius(
                        10
                    )
                }
            
            VStack (
                alignment: .leading
            ){
                Text(
                    workout.title
                )
                .font(
                    .title2
                )
                .bold()
                Spacer()
                Text(
                    workout.date
                )
                .font(
                    .subheadline
                )
            }.padding(
                .vertical,
                8
            )
            Spacer()
            VStack (
                alignment: .leading
            ){
                Text(
                    workout.duration
                )
                .font(
                    .title2
                )
                .bold()
                Spacer()
                Text(
                    workout.calories
                )
                .font(
                    .subheadline
                )
            }.padding(
                .vertical,
                8
            )
        }
    }
}

#Preview {
    WorkoutCard(
        workout: Workout(
            id: 1,
            title: "Running",
            image: "figure.run",
            duration: "47 min",
            color: .blue,
            date: "August 26, 2025",
            calories: "500 kCal"
        )
    )
}
