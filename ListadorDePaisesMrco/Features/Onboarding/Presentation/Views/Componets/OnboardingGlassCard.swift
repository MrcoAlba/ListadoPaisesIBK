//
//  OnboardingGlassCard.swift
//  ListadorDePaisesMrco
//
//  Created by Matias on 22/12/25.
//


import SwiftUI

struct OnboardingGlassCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 14) { content }
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 26, style: .continuous)
                            .stroke(Color.white.opacity(0.18), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.12), radius: 18, x: 0, y: 10)
            )
    }
}