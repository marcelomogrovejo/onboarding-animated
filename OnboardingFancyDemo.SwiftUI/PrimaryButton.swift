//
//  PrimaryButton.swift
//  OnboardingFancyDemo.SwiftUI
//
//  Created by Marcelo Mogrovejo on 26/11/2026.
//

import SwiftUI

struct PrimaryButton: View {
    var title: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .bold()
                .frame(height: 55)
                .frame(maxWidth: .infinity)
                .background(.black, in: Capsule())
                .tint(.white)
        }
    }
}
