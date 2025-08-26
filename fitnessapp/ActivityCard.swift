//
//  ActivityCard.swift
//  fitnessapp
//
//  Created by Hashan Ranasinghe on 2025-08-25.
//

import SwiftUI

struct ActivityCardData : Hashable,Identifiable{
    var id = UUID()
    var title: String
    var subtitle: String
    var color: Color
    var image: String
    var value: String
}

struct ActivityCard: View {
    @State var activity: ActivityCardData
    
    var body: some View {
        ZStack{
            Color(
                uiColor: .systemGray6
            )
            .cornerRadius(
                15
            )
            VStack{
                HStack{
                    VStack(
                        alignment: .leading,
                        spacing: 8
                    ) {
                        Text(
                            activity.title
                        )
                        .font(
                            .headline
                        )
                        Text(
                            activity.subtitle
                        )
                        .foregroundColor(
                            .gray
                        )
                    }
                    Spacer()
                    Image(
                        systemName: activity.image
                    )
                    .resizable()
                    .frame(
                        width: 40,
                        height: 40
                    )
                    .foregroundColor(
                        Color(
                            activity.color
                        )
                    )
                }
                Text(
                    activity.value
                )
                .font(
                    .title2
                )
                .bold()
            }.padding()
        }
    }
}

#Preview {
    ActivityCard(
        activity: ActivityCardData(
            title: "Today Steps",
            subtitle: "Goal 10,000",
            color: .blue,
            image: "figure.run",
            value: "12,123"
        )
    )
}
