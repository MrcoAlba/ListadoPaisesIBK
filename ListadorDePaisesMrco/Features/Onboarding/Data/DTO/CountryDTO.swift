//
//  CountryDTO.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

struct CountryDTO: Codable {
    let name: NameDTO?
    let cca2: String?
    let independent: Bool?
    let unMember: Bool?
    let capital: [String]?
    let region: RegionDTO?
    let subregion: String?
    let languages: [String: String]?
    let latlng: [Double]?
    let area: Double?
    let flag: String?
    let population: Int?
    let car: CarDTO?
    let continents: [ContinentDTO]?
    let flags: FlagDTO?
    let coatOfArms: CoatOfArmDTO?
    let borders: [String]?
}

struct NameDTO: Codable {
    let common, official: String?
}

enum RegionDTO: String, Codable {
    case africa = "Africa"
    case americas = "Americas"
    case antarctic = "Antarctic"
    case asia = "Asia"
    case europe = "Europe"
    case oceania = "Oceania"
}

struct CarDTO: Codable {
    let side: SideDTO?
}

enum SideDTO: String, Codable {
    case sideLeft = "left"
    case sideRight = "right"
}

enum ContinentDTO: String, Codable {
    case africa = "Africa"
    case antarctica = "Antarctica"
    case asia = "Asia"
    case europe = "Europe"
    case northAmerica = "North America"
    case oceania = "Oceania"
    case southAmerica = "South America"
}

struct CoatOfArmDTO: Codable {
    let png: String?
}

struct FlagDTO: Codable {
    let png: String?
    let alt: String?
}
