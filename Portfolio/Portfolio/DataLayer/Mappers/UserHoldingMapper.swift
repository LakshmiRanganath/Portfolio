//
//  UserHoldingMapper.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//


final class UserHoldingMapper: Mapper {
    func map(_ input: UserHoldingDTO) -> UserHolding {
        UserHolding(
            symbol: input.symbol,
            quantity: input.quantity,
            ltp: input.ltp,
            avgPrice: input.avgPrice,
            close: input.close,
            t1Holding: false
        )
    }
}

