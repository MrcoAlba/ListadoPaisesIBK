//
//  OnBoardingBordersCard.swift
//  ListadorDePaisesMrco
//
//  Created by Matias on 22/12/25.
//


import SwiftUI

struct OnBoardingBordersCard: View {
    let currentCountryContent: CurrentCountryPresentation
    let onButtonTap: () -> Void

    var body: some View {
        ZStack {
            OnboardingBackground()

            VStack(spacing: 18) {
                Spacer()

                VStack(spacing: 10) {
                    Text("¿Sabías que \(currentCountryContent.commonName) limita con?")
                        .font(.title2)
                        .fontWeight(.semibold)
                }
                .padding(.horizontal, 24)

                OnboardingGlassCard {
                    BordersCarouselView(countries: currentCountryContent.borderCountries)
                }
                .padding(.horizontal, 20)

                Spacer()

                Button(action: onButtonTap) {
                    HStack {
                        Text("Empecemos")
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
