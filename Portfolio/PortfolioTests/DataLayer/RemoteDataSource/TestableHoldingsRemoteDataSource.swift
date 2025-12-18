//
//  TestableHoldingsRemoteDataSource.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//


@testable import Portfolio
import Foundation

final class TestableHoldingsRemoteDataSource: HoldingsRemoteDataSource {

    private let session: URLSession

    init(session: URLSession) {
        self.session = session
        super.init()
    }

    override func request<T: Decodable>(url: URL,decoder: JSONDecoder = JSONDecoder()) async throws -> T {
        let (data, _) = try await session.data(from: url)
        return try JSONDecoder().decode(T.self, from: data)
    }
}
