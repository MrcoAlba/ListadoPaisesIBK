//
//  HTTPClient.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

protocol HTTPClient {
    func makeRequest(endpoint: Endpoint, baseURL: String) async throws(HTTPClientError) -> Data
}
