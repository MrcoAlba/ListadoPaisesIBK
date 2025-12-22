//
//  OnboardingBackground.swift
//  ListadorDePaisesMrco
//
//  Created by Matias on 22/12/25.
//


import SwiftUI

struct OnboardingBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.accentColor.opacity(0.35),
                    Color.accentColor.opacity(0.08),
                    Color(.systemBackground)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            Circle()
                .fill(Color.accentColor.opacity(0.18))
                .frame(width: 320, height: 320)
                .blur(radius: 20)
                .offset(x: 140, y: -260)

            Circle()
                .fill(Color.accentColor.opacity(0.10))
                .frame(width: 260, height: 260)
                .blur(radius: 30)
                .offset(x: -160, y: 220)
        }
    }
}