//
//  SelectionView.swift
//  OnboardingFancyDemo.SwiftUI
//
//  Created by Marcelo Mogrovejo on 26/11/2026.
//

import SwiftUI
import SpriteKit

struct Chip: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let icon: String
    let color: Color
}

struct SelectionView: View {
    var action: () -> Void
    @Environment(\.displayScale) private var displayScale
    @State private var selectedTitles: [String] = []
    @State private var scene: FocusScene? = nil
    let chips: [Chip] = [
        Chip(title: "Write", icon: "pencil.and.outline", color: .teal),
        Chip(title: "Cook", icon: "fork.knife", color: .green),
        Chip(title: "Work", icon: "laptopcomputer", color: .indigo),
        Chip(title: "Exersice", icon: "figure.run", color: .blue),
        Chip(title: "Podcast", icon: "mic.fill", color: .mint),
        Chip(title: "Explore", icon: "safari.fill", color: .cyan),
        Chip(title: "Learn", icon: "book.fill", color: .orange),
        Chip(title: "Code", icon: "curlybraces.square", color: .pink),
        Chip(title: "Design", icon: "paintpalette.fill", color: .yellow),
        Chip(title: "Research", icon: "magnifyinggall", color: .purple),
        Chip(title: "Meditate", icon: "brain.head.profile", color: .indigo),
        Chip(title: "Travel", icon: "airplane", color: .brown),
        Chip(title: "Finance", icon: "banknote", color: .magenta),
        Chip(title: "Garden", icon: "leaf", color: .lime),
        Chip(title: "Music", icon: "music.quarternote.3", color: .orangeRed),
        Chip(title: "Photo", icon: "camera", color: .gray),
        Chip(title: "Shop", icon: "cart", color: .brown2)
    ]

    var body: some View {
        ZStack{
            // Title
            VStack(spacing: 10) {
                Text("Build Around What You Love 💡")
                    .microAnimation(delay: 0.5)
                    .font(.system(size: 40)).bold()
                Text("Choosing activities helps you track progress and stay motivated every day")
                    .foregroundStyle(.secondary)
                    .microAnimation(delay: 0.8)
            }.multilineTextAlignment(.center)
                .frame(maxHeight: .infinity, alignment: .top)
                .padding(.top, 50)

            VStack(spacing: 0) {
                GeometryReader { proxy in
                    ZStack{
                        Color.clear
                            .onAppear{
                                if scene == nil {
                                    scene = FocusScene(
                                        size: proxy.size,
                                        chips: chips,
                                        displayScale: displayScale,
                                        backgroundColor: .clear,
                                        gravityY: -8,
                                        bounceFactor: 0.8,
                                        startDelay: 1.0,
                                        onSelectionChange: { selected in selectedTitles = selected }
                                    )
                                }
                            }
                        if let scene = scene {
                            SpriteView(scene: scene, options: [.allowsTransparency])
                                .ignoresSafeArea()
                        }
                    }
                }
                PrimaryButton(title: "Continue", action: { action() })
                    .padding(.top, 30).padding(.bottom, 34)
                    .microAnimation(delay: 1.2)
                Spacer()
            }
        }.padding(.horizontal, 30)
    }
}
