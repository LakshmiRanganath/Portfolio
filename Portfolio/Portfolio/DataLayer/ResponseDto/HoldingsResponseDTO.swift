//
//  HoldingsResponseDTO.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import Foundation

struct HoldingsResponseDTO: Codable, Sendable {
    let data: HoldingsDataDTO
}

struct HoldingsDataDTO: Codable, Sendable {
    let userHolding: [UserHoldingDTO]
}
