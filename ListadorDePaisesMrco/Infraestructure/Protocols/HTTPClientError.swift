//
//  HTTPClientError.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

enum HTTPClientError: Error {
    case badURL
    case networkUnavailable
    case badRequest
    case notFound
    case tooManyRequests
    case serverError
    case decodingError
}
