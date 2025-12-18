//
//  HoldingsRemoteDataSource.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import Foundation

class HoldingsRemoteDataSource: BaseRemoteDataSource, HoldingsRemoteDataSourceProtocol {
    static var FETCH_HOLDINGS_URL = "https://35dee773a9ec441e9f38d5fc249406ce.api.mockbin.io/"
    
    private let url =
        URL(string: FETCH_HOLDINGS_URL)!

    func fetchHoldingsDTO() async throws -> HoldingsResponseDTO {
        try await request(url: url)
    }
}


protocol HoldingsRemoteDataSourceProtocol {
    func fetchHoldingsDTO() async throws -> HoldingsResponseDTO
}
