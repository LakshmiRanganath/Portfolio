//
//  HoldingsViewModel.swift
//  Holdings
//
//  Created by Lakshmi Ranganatha Hema on 17/12/25.
//

@MainActor
class HoldingsViewModel {

    private let getHoldingsUseCase = GetHoldingsUseCase()

    private(set) var holdings: [UserHolding] = []
    private(set) var state: ViewState = .idle

    func loadHoldings() async {
        state = .loading
        do {
            holdings = try await getHoldingsUseCase.execute(())
            state = .success
        } catch {
            state = .error("Failed to fetch holdings")
        }
    }
    
    func setState(state: ViewState) {
        self.state = state
    }
    
    func setHoldings(holdings: [UserHolding]) {
        self.holdings = holdings
    }
}

extension HoldingsViewModel {

    /// 1. Current value = SumOF (LTP * quantity)
    var currentValue: Double {
        holdings.reduce(0) {
            $0 + ($1.ltp * Double($1.quantity))
        }
    }

    /// 2. Total investment = SumOF((avgPrice * quantity)
    var totalInvestment: Double {
        holdings.reduce(0) {
            $0 + ($1.avgPrice * Double($1.quantity))
        }
    }

    /// 3. Total P&L = currentValue - totalInvestment
    var totalPNL: Double {
        currentValue - totalInvestment
    }

    /// 4. Today’s P&L = SumOF ((close - ltp) * quantity)
    var todaysPNL: Double {
        holdings.reduce(0) {
            $0 + (($1.close - $1.ltp) * Double($1.quantity))
        }
    }
    
    var pNLpercent: Double {
        guard totalInvestment != 0 else { return 0 }
        return (totalPNL / totalInvestment) * 100
    }
}

