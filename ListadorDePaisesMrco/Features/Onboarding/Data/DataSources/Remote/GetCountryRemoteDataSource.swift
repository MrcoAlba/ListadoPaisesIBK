//
//  GetCountryRemoteDataSource.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

class GetCountryByCca2RemoteDataSource {
    private let httpClient: HTTPClient
    private let decoder: JSONDecoderWrapper
    
    init(httpClient: HTTPClient, decoder: JSONDecoderWrapper) {
        self.httpClient = httpClient
        self.decoder = decoder
    }
}

extension GetCountryByCca2RemoteDataSource: GetCountryByCca2RemoteDataSourceType {
    func search(cca2: String) async throws(HTTPClientError) -> [CountryDTO] {
        let endpoint = Endpoint(
            path: "alpha/\(cca2)",
            method: .get
        )
        
        let result = try await httpClient.makeRequest(
            endpoint: endpoint,
            baseURL: "https://restcountries.com/v3.1/"
        )
        
        return try decoder.decode([CountryDTO].self, from: result)
    }
}
