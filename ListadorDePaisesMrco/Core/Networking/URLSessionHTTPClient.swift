//
//  URLSessionHTTPClient.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

final class URLSessionHTTPClient {
    private let session: URLSession
    private let requestMaker: URLSessionRequestMaker
    private let errorResolver: URLSessionErrorResolver
    
    init(
        session: URLSession = .shared,
        requestMaker: URLSessionRequestMaker,
        errorResolver: URLSessionErrorResolver
    ) {
        self.session = session
        self.requestMaker = requestMaker
        self.errorResolver = errorResolver
    }
}

extension URLSessionHTTPClient: HTTPClient {
    func makeRequest(endpoint: Endpoint, baseURL: String) async throws(HTTPClientError) -> Data {
        
        guard let url = requestMaker.url(endpoint: endpoint, baseURL: baseURL) else {
            throw .badURL
        }
        
        do {
            let (data, response) = try await session.data(from: url)
            
            guard let http = response as? HTTPURLResponse else {
                throw HTTPClientError.serverError
            }
            
            guard (200...299).contains(http.statusCode) else {
                throw errorResolver.resolve(statusCode: http.statusCode)
            }
            
            return data
            
        } catch {
            throw errorResolver.resolve(error: error)
        }
    }
}
