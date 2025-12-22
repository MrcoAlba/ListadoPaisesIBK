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
        VStack(spacing: 16) {
            Spacer()

            Text("¿Sabías que ...")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Los países limítrofes de \(currentCountryContent.commonName):")
                .font(.subheadline)
            //Carrusel
            Spacer()

            Button {
                onButtonTap()
            } label: {
                Text("Empecemos!")
            }
            .padding()
        }
    }
}
