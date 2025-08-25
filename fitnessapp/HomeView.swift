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
    var body: some View {
        VStack{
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
                    VStack(
                        alignment: .leading
                    ){
                        Text(
                            "Caleries Burned"
                        )
                        .font(
                            .headline
                        )
                        Text(
                            "123 kcal"
                        )
                    }.padding()
                    
                    VStack(
                        alignment: .leading
                    ){
                        Text(
                            "Active"
                        )
                        .font(
                            .headline
                        )
                        Text(
                            "52 mins"
                        )
                    }.padding()
                    
                    VStack(
                        alignment: .leading
                    ){
                        Text(
                            "Stand"
                        )
                        .font(
                            .headline
                        )
                        Text(
                            "8 hours"
                        )
                    }.padding()
                }
                Spacer()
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
        }
        Spacer()
    }
}

#Preview {
    HomeView()
}
