//
//  URLSessionErrorResolver.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

final class URLSessionErrorResolver {

    func resolve(statusCode: Int) -> HTTPClientError {
        switch statusCode {
        case 400:
            return .badRequest
        case 404:
            return .notFound
        case 429:
            return .tooManyRequests
        case 500...599:
            return .serverError
        default:
            return .serverError
        }
    }

    func resolve(error: Error) -> HTTPClientError {
        if let urlError = error as? URLError {
            switch urlError.code {
            case .notConnectedToInternet, .networkConnectionLost, .timedOut:
                return .networkUnavailable
            default:
                return .networkUnavailable
            }
        }
        return .serverError
    }
}
