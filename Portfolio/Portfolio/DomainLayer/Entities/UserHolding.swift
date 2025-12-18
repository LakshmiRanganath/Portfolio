//
//  UserHolding.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

import Foundation

struct UserHolding {
    let symbol: String
    let quantity: Int
    let ltp: Double
    let avgPrice: Double
    let close: Double
    let t1Holding: Bool
}

extension UserHolding {
    
    /// P&L = (LTP - Avg Price) * Quantity
    var pnl: Double {
        (ltp - avgPrice) * Double(quantity)
    }
}

