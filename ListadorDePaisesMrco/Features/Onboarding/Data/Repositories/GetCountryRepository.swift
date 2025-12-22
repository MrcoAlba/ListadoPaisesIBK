//
//  GetCountryRepository.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

class GetCountryRepository {
    private let remoteDataSource: GetCountryByCca2RemoteDataSourceType
    
    init(
        remoteDataSource: GetCountryByCca2RemoteDataSourceType
    ) {
        self.remoteDataSource = remoteDataSource
    }
}

extension GetCountryRepository {
    func fetch(cca2: String) async throws(HTTPClientError) -> [CountryDTO] {
        do {
            return try await remoteDataSource.search(cca2: cca2)
        }
        catch {
            throw error
        }
    }
}
