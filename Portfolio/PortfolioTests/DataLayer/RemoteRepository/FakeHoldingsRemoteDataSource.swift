//
//  FakeHoldingsRemoteDataSource.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//

import XCTest
@testable import Portfolio

final class FakeHoldingsRemoteDataSource: HoldingsRemoteDataSourceProtocol {

    var result: Result<HoldingsResponseDTO, Error>!

    func fetchHoldingsDTO() async throws -> HoldingsResponseDTO {
        switch result! {
        case .success(let response):
            return response
        case .failure(let error):
            throw error
        }
    }
}
