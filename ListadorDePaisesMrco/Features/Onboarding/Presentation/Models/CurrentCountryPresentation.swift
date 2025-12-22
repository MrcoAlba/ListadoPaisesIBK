//
//  CurrentCountryPresentation.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

struct CurrentCountryPresentation{
    let commonName: String
    let officialName: String
    let flagURL: String
    let coatOfArmsURL: String
    let flagEmoji: String
    let borderCountries: [CountryPresentation]
}


extension CurrentCountryPresentation{
    
    static let currentCountry = CurrentCountryPresentation(
        commonName: "Peru",
        officialName: "Republic of Peru",
        flagURL: "https://flagcdn.com/w320/pe.png",
        coatOfArmsURL: "https://mainfacts.com/media/images/coats_of_arms/pe.png",
        flagEmoji: "🇵🇪",
        borderCountries: [
            CountryPresentation.chileMock,
            CountryPresentation.boliviaMock,
            CountryPresentation.ecuadorMock
        ]
    )
    
}
