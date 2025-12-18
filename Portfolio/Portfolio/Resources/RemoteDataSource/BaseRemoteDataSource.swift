//
//  BaseRemoteDataSource.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//


import Foundation

class BaseRemoteDataSource {

    // Shared network client for all remote data sources
    private lazy var networkClient: NetworkClientProtocol = NetworkClient()

    // Generic request + decode
    func request<T: Decodable>(url: URL, decoder: JSONDecoder = JSONDecoder()) async throws -> T {
        let data = try await networkClient.request(url: url)

        return try decoder.decode(T.self, from: data)
    }
}
