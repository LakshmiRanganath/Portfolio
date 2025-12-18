//
//  TestableHoldingsViewModel.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//

@testable import Portfolio
import XCTest

@MainActor
final class TestableHoldingsViewModel: HoldingsViewModel {

    private let stubbedHoldings: [UserHolding]
    private let shouldFail: Bool

    init(
        holdings: [UserHolding] = [],
        shouldFail: Bool = false
    ) {
        self.stubbedHoldings = holdings
        self.shouldFail = shouldFail
        super.init()
    }

    override func loadHoldings() async {
        setState(state: .loading)

        if shouldFail {
            setState(state: .error("Failed to fetch holdings"))
        } else {
            setHoldings(holdings: stubbedHoldings)
            setState(state: .success)
        }
    }
    func makeHolding(symbol: String = "TCS", quantity: Int, ltp: Double, avgPrice: Double, close: Double) -> UserHolding {
        UserHolding(symbol: symbol,
                    quantity: quantity,
                    ltp: ltp,
                    avgPrice: avgPrice,
                    close: close,
                    t1Holding: false
        )
    }
    
    func testLoadHoldingsSuccess() async {
        let holdings = [
            makeHolding(quantity: 10, ltp: 120, avgPrice: 100, close: 110)
        ]

        let vm = TestableHoldingsViewModel(holdings: holdings)

        await vm.loadHoldings()

        XCTAssertEqual(vm.state, .success)
        XCTAssertEqual(vm.holdings.count, 1)
    }

    func testLoadHoldingsFailure() async {
        let vm = TestableHoldingsViewModel(shouldFail: true)

        await vm.loadHoldings()

        XCTAssertEqual(vm.state, .error("Failed to fetch holdings"))
    }

    func testCurrentValue() async {
        let holdings = [
            makeHolding(quantity: 10, ltp: 100, avgPrice: 90, close: 95),
            makeHolding(quantity: 5, ltp: 200, avgPrice: 180, close: 190)
        ]

        let vm = TestableHoldingsViewModel(holdings: holdings)
        await vm.loadHoldings()

        XCTAssertEqual(vm.currentValue, (10 * 100) + (5 * 200))
    }

    func testTotalInvestment() async {
        let holdings = [
            makeHolding(quantity: 10, ltp: 100, avgPrice: 80, close: 95)
        ]

        let vm = TestableHoldingsViewModel(holdings: holdings)
        await vm.loadHoldings()

        XCTAssertEqual(vm.totalInvestment, 10 * 80)
    }

    func testTotalPNL() async {
        let holdings = [
            makeHolding(quantity: 10, ltp: 120, avgPrice: 100, close: 110)
        ]

        let vm = TestableHoldingsViewModel(holdings: holdings)
        await vm.loadHoldings()

        XCTAssertEqual(vm.totalPNL, (120 - 100) * 10)
    }

    func testTodaysPNL() async {
        let holdings = [
            makeHolding(quantity: 10, ltp: 100, avgPrice: 90, close: 110)
        ]

        let vm = TestableHoldingsViewModel(holdings: holdings)
        await vm.loadHoldings()

        XCTAssertEqual(vm.todaysPNL, (110 - 100) * 10)
    }

    func testPNLPercent() async {
        let holdings = [
            makeHolding(quantity: 10, ltp: 120, avgPrice: 100, close: 110)
        ]

        let vm = TestableHoldingsViewModel(holdings: holdings)
        await vm.loadHoldings()

        XCTAssertEqual(vm.pNLpercent, ((1200 - 1000) / 1000) * 100)
    }
    
    func testPNLPercentZeroInvestment() async {
        let holdings = [
            makeHolding(quantity: 10, ltp: 100, avgPrice: 0, close: 100)
        ]

        let vm = TestableHoldingsViewModel(holdings: holdings)
        await vm.loadHoldings()

        XCTAssertEqual(vm.pNLpercent, 0)
    }

}
