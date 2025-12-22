//
//  CountryPresentation.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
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
    let coatOfArmsURL: String?
    let latlng: (lat: Double, lng: Double)?
    let borderCountries: [CountryPresentation]
}


extension CountryPresentation{
    
    static let chileMock = CountryPresentation(
        cca2: "CL",
        cca3: "123",
        commonName: "Chile",
        officialName: "Republic of Chile",
        capital: "Santiago",
        region: "Americas",
        subregion: "South America",
        population: 19458310,
        area: 756102,
        languages: ["Spanish"],
        currencyNames: ["Chilean peso"],
        flagEmoji: "🇨🇱",
        flagURL: "https://flagcdn.com/w320/cl.png",
        coatOfArmsURL: "https://mainfacts.com/media/images/coats_of_arms/cl.png",
        
        latlng: (lat: -35.6751, lng: -71.5430),
        borderCountries: []
    )
    
    static let boliviaMock = CountryPresentation(
        cca2: "BO",
        cca3: "456",
        commonName: "Bolivia",
        officialName: "Plurinational State of Bolivia",
        capital: "Sucre",
        region: "Americas",
        subregion: "South America",
        population: 12006031,
        area: 1098581,
        languages: ["Spanish", "Quechua", "Aymara"],
        currencyNames: ["Bolivian boliviano"],
        flagEmoji: "🇧🇴",
        flagURL: "https://flagcdn.com/w320/bo.png",
        coatOfArmsURL: "https://mainfacts.com/media/images/coats_of_arms/bo.png",
        latlng: (lat: -16.2902, lng: -63.5887),
        borderCountries: []
    )
    
    static let ecuadorMock = CountryPresentation(
        cca2: "EC",
        cca3: "ECU",
        commonName: "Ecuador",
        officialName: "Republic of Ecuador",
        capital: "Quito",
        region: "Americas",
        subregion: "South America",
        population: 18001000,
        area: 256369,
        languages: ["Spanish"],
        currencyNames: ["United States dollar"],
        flagEmoji: "🇪🇨",
        flagURL: "https://flagcdn.com/w320/ec.png",
        coatOfArmsURL: "https://mainfacts.com/media/images/coats_of_arms/ec.png",
        latlng: (lat: -1.8312, lng: -78.1834),
        borderCountries: []
    )
    
}
