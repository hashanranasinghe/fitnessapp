//
//  HomeView.swift
//  fitnessapp
//
//  Created by Hashan Ranasinghe on 2025-08-25.
//

import SwiftUI

struct HomeView: View {
    
    @StateObject var viewModel = HomeViewModel()
    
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
                                progress: $viewModel.caloriesBurned,
                                goal:600,
                                color: .red
                            )
                            ProgressView(
                                progress: $viewModel.active,
                                goal:60,
                                color: .green
                            )
                            .padding(
                                20
                            )
                            ProgressView(
                                progress: $viewModel.stand,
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
                    columns: viewModel.columns
                ){
                    ForEach(
                        viewModel.mockData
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
                        viewModel.mockWorkoutData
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

