//
//  HoldingsRepository.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import Foundation

class HoldingsRepository: HoldingsRepositoryProtocol {
    
    private let remoteDataSource = HoldingsRemoteDataSource()
    private let localDataSource = HoldingsLocalDataSource()
    private let mapper = UserHoldingMapper()
    
    func fetchHoldings() async throws -> [UserHolding] {
        do {
            let response = try await remoteDataSource.fetchHoldingsDTO()
            try localDataSource.syncHoldings(response.data.userHolding)
            return response.data.userHolding.map { mapper.map($0) }
        } catch {
            let holdingsDTO = try localDataSource.fetchHoldings().map {
                UserHoldingDTO(holding: $0)
            }
            return holdingsDTO.map { mapper.map($0) }
        }
    }
}
