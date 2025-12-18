//
//  UserHoldingContext.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//

import CoreData
import Foundation

extension UserHoldingCD {
    func apply(holding: UserHoldingDTO) {
        symbol = holding.symbol
        quantity = Int64(holding.quantity)
        ltp = holding.ltp
        avgPrice = holding.avgPrice
        close = holding.close
    }
}
