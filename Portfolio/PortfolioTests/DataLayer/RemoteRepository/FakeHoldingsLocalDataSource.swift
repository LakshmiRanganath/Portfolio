//
//  FakeHoldingsLocalDataSource.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//

import XCTest
@testable import Portfolio
internal import CoreData

final class FakeHoldingsLocalDataSource {

    var storedHoldings: [UserHoldingDTO] = []
    var syncCalled = false

    func syncHoldings(_ holdings: [UserHoldingDTO]) throws {
        syncCalled = true
        storedHoldings = holdings
    }

    func fetchHoldings() throws -> [UserHoldingCD] {
        storedHoldings.map { dto in
            let cd = UserHoldingCD(context: TestPersistenceController.shared.container.viewContext)
            cd.apply(holding: dto)
            return cd
        }
    }
}
