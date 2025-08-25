//
//  ProgressView.swift
//  fitnessapp
//
//  Created by Hashan Ranasinghe on 2025-08-25.
//

import SwiftUI

struct ProgressView: View {
    @Binding var progress: Int
    var goal: Int
    var color: Color
    private let width: CGFloat = 20
    var body: some View {
        ZStack{
    
                Circle()
                    .stroke(
                        Color(color)
                            .opacity(
                                0.3
                            ),
                        lineWidth: width
                    )
            Circle()
                .trim(
                    from: 0,
                    to: CGFloat(
                        progress
                    )/CGFloat(
                        goal
                    )
                    
                )
                .stroke(
                    Color(color),
                    style: StrokeStyle(
                        lineWidth:width,
                        lineCap: .round
                    )
                ).rotationEffect(
                    .degrees(
                        -90
                    )
                )
            
            
        }.padding()
    }
}

#Preview {
    ProgressView(
        progress: .constant(
            100
        ),
        goal:200,
        color: .red
    )
}
