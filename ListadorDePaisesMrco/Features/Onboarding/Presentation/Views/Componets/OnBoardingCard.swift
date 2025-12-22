//
//  OnBoardingCard.swift
//  ListadorDePaisesMrco
//
//  Created by Matias on 21/12/25.
//

import SwiftUI

struct OnBoardingCard: View {
    let currentCountryContent: CurrentCountryPresentation
    let onButtonTap: () -> Void

    var body: some View {
        ZStack {
            OnboardingBackground()

            VStack(spacing: 18) {
                Spacer()

                VStack(spacing: 10) {
                    OnboardingChip(systemImage: "location.fill", title: "Ubicación detectada")

                    Text("Gracias por viistarnos desde...")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, 24)

                OnboardingGlassCard {
                    HStack(spacing: 10) {
                        Text(currentCountryContent.flagEmoji)
                            .font(.largeTitle)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(currentCountryContent.commonName)
                                .font(.title2)
                                .fontWeight(.bold)

                            Text(currentCountryContent.officialName)
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 18)
                    .padding(.top, 18)
                    FixedSizeAsyncImage(url: currentCountryContent.coatOfArmsURL)
                        .padding(.bottom, 18)
                }
                .padding(.horizontal, 20)

                Spacer()

                Button(action: onButtonTap) {
                    HStack {
                        Text("Continuar")
                            .font(.headline)
                        Spacer()
                        Image(systemName: "arrow.right")
                            .font(.headline)
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding(.horizontal, 24)
                .padding(.bottom, 28)
            }
        }
    }
}
