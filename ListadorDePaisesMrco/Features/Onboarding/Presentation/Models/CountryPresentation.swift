//
//  CountryPresentation.swift
//  ListadorDePaisesMrco
//
//  Created by Matias on 21/12/25.
//

import Foundation

struct CountryPresentation {
    let cca2: String
    let cca3: String
    let commonName: String
    let officialName: String
    let capital: String?
    let region: String
    let subregion: String?
    let population: Int
    let area: Double
    let languages: [String]
    let currencyNames: [String]
    let flagEmoji: String
    let flagURL: String?
    let latlng: (lat: Double, lng: Double)?
    let borderCountries: [CountryPresentation]
}
