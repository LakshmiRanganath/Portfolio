//
//  Strings.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//


import Foundation

enum Strings {
    
    enum Navigation {
        static let portfolio = "PORTFOLIO"
        static let positions = "POSITIONS"
        static let holdings = "HOLDINGS"
    }
    
    enum HoldingsFooter {
        static let profitAndLoss = "Profit & Loss*"
        static let currentValue = "Current value*"
        static let totalInvestment = "Total investment*"
        static let todaysPL = "Today’s Profit & Loss*"
    }
    
    enum Errors {
        static let genericError = "Something went wrong. Please try again."
        static let noInternet = "No internet connection."
    }
    
    enum Buttons {
        static let retry = "Retry"
        static let search = "Search"
        static let sort = "Sort"
    }
    
    enum HoldingsTableView {
        static let holdingTableViewCell = "HoldingTableViewCell"
        static let t1Holdings = "T1 Holding"
    }
    
    enum HoldingsCell {
        static let netQty = "NET QTY:"
        static let ltp = "LTP:"
        static let pnl = "P&L:"
    }
    
    enum Currency {
        static let indianRupee = "₹"
    }
    
    enum Positions {
        static let positionsScreen = "Positions Screen"
    }
}
