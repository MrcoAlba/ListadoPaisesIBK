//
//  OnBoardingCard.swift
//  ListadorDePaisesMrco
//
//  Created by Matias on 21/12/25.
//


import SwiftUI

struct OnBoardingCard: View{
    let currentCountryContent: CurrentCountryPresentation
    let onButtonTap : () -> Void
    
    var body : some View{
        
        VStack(alignment: .center, spacing: 10){
            Spacer()
            Text("MARCO LANDAURO IBK")
            Spacer()
            Text("Hemos detectado que nos visitas desde la región de...")
                .font(.subheadline)
                .multilineTextAlignment(.center)

            Text("\(currentCountryContent.commonName) \(currentCountryContent.flagEmoji)")
                .font(.title)
                .fontWeight(.semibold)

            AsyncImage(url: URL(string: currentCountryContent.flagURL)) { phase in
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
            Spacer()
            Button {
                //Ir a la siguiente pantalla
            } label: {
                Text("Continuar")
            }
            .padding()
        }
        
    }
}
