//
//  OnboardingView.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import SwiftUI

struct OnboardingView: View {
    let countryDetail: CurrentCountryPresentation

    var body: some View {
        VStack(spacing: 16) {
            Text("Hemos detectado que nos visitas desde la región de...")
                .font(.subheadline)
                .multilineTextAlignment(.center)

            Text("\(countryDetail.commonName) \(countryDetail.flagEmoji)")
                .font(.title)
                .fontWeight(.semibold)

            AsyncImage(url: URL(string: countryDetail.flagURL)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(height: 180)

                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity, maxHeight: 180)

                case .failure:
                    Image(systemName: "flag.slash")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 80)
                        .foregroundColor(.secondary)

                @unknown default:
                    EmptyView()
                }
            }
        }
        .padding()
    }
}


#Preview {
    OnboardingView(countryDetail: CurrentCountryPresentation.currentCountry)
}
