//
//  HoldingsRepositoryTests.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//


import XCTest
@testable import Portfolio

final class HoldingsRepositoryTests: XCTestCase {

    private var remote: FakeHoldingsRemoteDataSource!
    private var local: FakeHoldingsLocalDataSource!
    private var repository: TestableHoldingsRepository!

    override func setUp() {
        super.setUp()
        remote = FakeHoldingsRemoteDataSource()
        local = FakeHoldingsLocalDataSource()
        repository = TestableHoldingsRepository(remote: remote, local: local)
    }
    
    func test_fetchHoldings_remoteSuccess_returnsMappedHoldings() async throws {
        let dto = UserHoldingDTO(symbol: "TCS",
                                 quantity: 10,
                                 ltp: 100,
                                 avgPrice: 90,
                                 close: 95)

        remote.result = .success(
            HoldingsResponseDTO(
                data: .init(userHolding: [dto])
            )
        )

        let result = try await repository.fetchHoldings()

        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.symbol, "TCS")
        XCTAssertTrue(local.syncCalled)
    }
    
    func test_fetchHoldings_remoteFailure_returnsLocalHoldings() async throws {
        let dto = UserHoldingDTO(symbol: "INFY",
                                 quantity: 5,
                                 ltp: 150,
                                 avgPrice: 140,
                                 close: 145)

        local.storedHoldings = [dto]
        remote.result = .failure(NSError(domain: "network", code: -1))

        let result = try await repository.fetchHoldings()

        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.symbol, "INFY")
    }
}
