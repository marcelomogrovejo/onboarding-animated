//
//  FirstScreen.swift
//  OnboardingFancyDemo.SwiftUI
//
//  Created by Marcelo Mogrovejo on 26/11/2026.
//

import SwiftUI

struct FirstScreen: View {
    let features: [Feature] = [
        Feature(icon: "magnifyingglass", title: "Find new activities", subtitle: "Discover fresh ideas that spark your interest", color: .blue),
        Feature(icon: "figure.mind.and.body", title: "Stay calm and mindful", subtitle: "Find new activities that spark your interest", color: .green),
        Feature(icon: "lightbulb.fill", title: "Boost your creativity", subtitle: "Stay calm and mindful while exploring habits", color: .orange),
        Feature(icon: "trophy.fill", title: "Build lasting routines", subtitle: "Boost your creativity with daily inspiration", color: .purple)
    ]
    var action: () -> Void

    var body: some View {
        VStack{
            Spacer()
            Spacer()

            Image("Rocket").resizable().scaledToFit()
                .frame(width: 150, height: 150)
                .microAnimation(delay: 0.2)
            Spacer()

            VStack(spacing: 36) {
                ForEach(features.indices, id: \.self) { index in
                    FeatureView(feature: features[index])
                        .microAnimation(delay: 0.4 + Double(index) * 0.3)
                }
            }
            Spacer()

            PrimaryButton(title: "Continue", action: { action() })
                .microAnimation(delay: 1.5)
            Spacer()
        }
        .padding(.horizontal, 30)
    }
}
