//
//  FitnessTabView.swift
//  fitnessapp
//
//  Created by Hashan Ranasinghe on 2025-08-25.
//

import SwiftUI

struct FitnessTabView: View {
    
    @State var selectedTab = 0
    
    init() {
    let appreance = UITabBarAppearance()
        appreance
            .configureWithOpaqueBackground()
        appreance.stackedLayoutAppearance.selected.iconColor = .green
        appreance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.green]
        UITabBar
            .appearance().scrollEdgeAppearance = appreance
    }
    
    var body: some View {
        TabView(
            selection: $selectedTab
        ) {
            Tab(
                "Home",
                systemImage: "house",
                value: 0
            ){
                HomeView()
            }
            Tab(
                "History",
                systemImage: "chart.xyaxis.line",
                value: 1
            ){
                HistoryView()
            }
        }
    }
}

#Preview {
    FitnessTabView()
}
