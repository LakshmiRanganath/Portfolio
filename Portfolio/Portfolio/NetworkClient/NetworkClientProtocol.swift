//
//  NetworkClientProtocol.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import Foundation

protocol NetworkClientProtocol: Sendable {
    func request(url: URL) async throws -> Data
}

final class NetworkClient: NetworkClientProtocol {
    func request(url: URL) async throws -> Data {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              200..<300 ~= http.statusCode else {
            throw URLError(.badServerResponse)
        }
        return data
    }
}
