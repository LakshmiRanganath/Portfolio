//
//  MockGetHoldingsUseCase.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//


@testable import Portfolio
import XCTest

final class MockGetHoldingsUseCase: GetHoldingsUseCase {

    var result: Result<[UserHolding], Error>!

    override func execute(_ input: Void) async throws -> [UserHolding] {
        switch result {
        case .success(let holdings):
            return holdings
        case .failure(let error):
            throw error
        case .none:
            return []
        }
    }
}
