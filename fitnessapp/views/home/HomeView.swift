//
//  HomeView.swift
//  fitnessapp
//
//  Created by Hashan Ranasinghe on 2025-08-25.
//

import SwiftUI

struct HomeView: View {
    
    @State var caloriesBurned: Int = 123
    @State var active: Int = 52
    @State var stand: Int=8
    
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
    var body: some View {
        NavigationStack {
            ScrollView{
                VStack (
                    alignment: .leading
                ){
                    Text(
                        "Welcome"
                    )
                    .font(
                        .title
                    )
                    
                    HStack{
                        VStack (
                            alignment: .leading
                        ){
                            BasicDataCard(
                                title: "Calories",
                                subtitle: "123",
                                color: .red
                            )
                            BasicDataCard(
                                title: "Active",
                                subtitle: "52 mins",
                                color: .green
                            )
                            BasicDataCard(
                                title: "Stand",
                                subtitle:   "8 hours",
                                color: .blue
                            )
                        }
                        ZStack {
                            ProgressView(
                                progress: $caloriesBurned,
                                goal:600,
                                color: .red
                            )
                            ProgressView(
                                progress: $active,
                                goal:60,
                                color: .green
                            )
                            .padding(
                                20
                            )
                            ProgressView(
                                progress: $stand,
                                goal:60,
                                color: .blue
                            )
                            .padding(
                                40
                            )
                        }
                    }
                    TitleRow(
                        title: "Fitness Activity",
                        destination: EmptyView()
                        
                    )
                }
                LazyVGrid(
                    columns: columns
                ){
                    ForEach(
                        mockData
                    ){
                        activity in ActivityCard(
                            activity: activity
                        )
                    }
                }
                TitleRow(
                    title: "Recent workouts"
                    ,
                    destination: EmptyView()
                )
                LazyVStack{
                    ForEach(
                        mockWorkoutData
                    ){
                        workout in WorkoutCard(
                            workout: workout
                        )
                    }
                }
   
            }.padding()
        }
        
        Spacer()
    }
}

#Preview {
    HomeView()
}

struct BasicDataCard: View {
    var title: String
    var subtitle: String
    var color : Color
    var body: some View {
        VStack(
            alignment: .leading
        ){
            Text(
                title
            )
            .font(
                .headline
            ).foregroundColor(
                Color(
                    color
                )
            )
            Text(
                subtitle
            )
        }.padding()
    }
}

struct TitleRow<Destination: View>: View {
    var title: String
    var destination: Destination
    
    var body: some View {
        HStack {
            Text(
                title
            )
            .font(
                .title2
            )
            Spacer()
            NavigationLink {
                destination
            } label: {
                Text(
                    "Show more"
                )
                .padding(
                    10
                )
                .foregroundColor(
                    .white
                )
                .background(
                    .blue
                )
                .cornerRadius(
                    30
                )
            }
        }
    }
}

