//
//  GetCountryRemoteDataSourceType.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

protocol GetCountryByCca2RemoteDataSourceType {
    func search(cca2: String) async throws(HTTPClientError) -> [CountryDTO]
}
