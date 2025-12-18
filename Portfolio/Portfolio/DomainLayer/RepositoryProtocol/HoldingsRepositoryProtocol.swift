//
//  HoldingsRepositoryProtocol.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import Foundation

protocol HoldingsRepositoryProtocol {
    func fetchHoldings() async throws -> [UserHolding]
}
