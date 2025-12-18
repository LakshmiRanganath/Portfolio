//
//  UserHoldingDTO.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import Foundation

struct UserHoldingDTO: Codable {
    let symbol: String
    let quantity: Int
    let ltp: Double
    let avgPrice: Double
    let close: Double
}

extension UserHoldingDTO {
    init(holding: UserHoldingCD) {
        symbol = holding.symbol ?? ""
        quantity = Int(holding.quantity)
        ltp = holding.ltp
        avgPrice = holding.avgPrice
        close = holding.close
    }
}
