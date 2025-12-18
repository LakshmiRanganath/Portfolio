//
//  GetHoldingsUseCase.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//


class GetHoldingsUseCase: InOutUseCase {

    typealias Input = Void
    typealias Output = [UserHolding]

    private let repository = HoldingsRepository()

    func execute(_ input: Void) async throws -> [UserHolding] {
        try await repository.fetchHoldings()
    }
}
