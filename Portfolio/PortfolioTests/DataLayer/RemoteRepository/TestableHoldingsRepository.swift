//
//  TestableHoldingsRepository.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//

import XCTest
@testable import Portfolio

final class TestableHoldingsRepository: HoldingsRepository {

    let fakeRemote: FakeHoldingsRemoteDataSource
    let fakeLocal: FakeHoldingsLocalDataSource

    init(
        remote: FakeHoldingsRemoteDataSource,
        local: FakeHoldingsLocalDataSource
    ) {
        self.fakeRemote = remote
        self.fakeLocal = local
        super.init()
    }

    override func fetchHoldings() async throws -> [UserHolding] {
        do {
            let response = try await fakeRemote.fetchHoldingsDTO()
            try fakeLocal.syncHoldings(response.data.userHolding)
            return response.data.userHolding.map { UserHoldingMapper().map($0) }
        } catch {
            let holdingsDTO = try fakeLocal.fetchHoldings().map {
                UserHoldingDTO(holding: $0)
            }
            return holdingsDTO.map { UserHoldingMapper().map($0) }
        }
    }
}
