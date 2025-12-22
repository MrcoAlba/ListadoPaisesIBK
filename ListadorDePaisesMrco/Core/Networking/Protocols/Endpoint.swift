//
//  Endpoint.swift
//  ListadorDePaisesMrco
//
//  Created by Marco Antonio Landauro Alba on 21/12/25.
//

import Foundation

struct Endpoint {
    let path: String
    let queryParameters: [String: Any]? = nil
    let method: HTTPMethod
}
