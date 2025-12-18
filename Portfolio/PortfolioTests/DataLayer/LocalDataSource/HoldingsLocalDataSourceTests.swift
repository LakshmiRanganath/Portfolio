//
//  HoldingsLocalDataSourceTests.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//


import XCTest
internal import CoreData
@testable import Portfolio

final class HoldingsLocalDataSourceTests: XCTestCase {
    
    private var context: NSManagedObjectContext!
    private var dataSource: HoldingsLocalDataSource!
    
    override func setUp() {
        super.setUp()
        context = TestPersistenceController.shared.container.viewContext
        dataSource = HoldingsLocalDataSource(context: context)
    }
    
    override func tearDown() {
        dataSource.clear()
        context = nil
        dataSource = nil
        super.tearDown()
    }
    
    func testFetchHoldings_empty() throws {
        let holdings = try dataSource.fetchHoldings()
        XCTAssertTrue(holdings.isEmpty)
    }
    
    func testAddHolding() throws {
        let dto = UserHoldingDTO(symbol: "AAPL",
                                 quantity: 10,
                                 ltp: 150,
                                 avgPrice: 140,
                                 close: 148)
        
        dataSource.add(holding: dto)
        
        let holdings = try dataSource.fetchHoldings()
        XCTAssertEqual(holdings.count, 1)
        XCTAssertEqual(holdings.first?.symbol, "AAPL")
    }
    
    func testSyncHoldings_insert() throws {
        let holdings = [
            UserHoldingDTO(symbol: "AAPL", quantity: 10, ltp: 150, avgPrice: 140, close: 148),
            UserHoldingDTO(symbol: "GOOG", quantity: 5, ltp: 2800, avgPrice: 2700, close: 2750)
        ]
        
        try dataSource.syncHoldings(holdings)
        
        let result = try dataSource.fetchHoldings()
        XCTAssertEqual(result.count, 2)
    }
    
    func testSyncHoldings_update() throws {
        let initial = UserHoldingDTO(symbol: "AAPL",
                                     quantity: 10,
                                     ltp: 150,
                                     avgPrice: 140,
                                     close: 148)
        
        try dataSource.syncHoldings([initial])
        
        let updated = UserHoldingDTO(symbol: "AAPL",
                                     quantity: 20,
                                     ltp: 155,
                                     avgPrice: 140,
                                     close: 150)
        
        try dataSource.syncHoldings([updated])
        
        let result = try dataSource.fetchHoldings()
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.quantity, 20)
    }
    
    func testSyncHoldings_deleteRemoved() throws {
        let initial = [
            UserHoldingDTO(symbol: "AAPL",
                           quantity: 10,
                           ltp: 150,
                           avgPrice: 140,
                           close: 148),
            UserHoldingDTO(symbol: "GOOG",
                           quantity: 5,
                           ltp: 2800,
                           avgPrice: 2700,
                           close: 2750)]
        
        try dataSource.syncHoldings(initial)
        
        let updated = [
            UserHoldingDTO(symbol: "AAPL",
                           quantity: 10,
                           ltp: 150,
                           avgPrice: 140,
                           close: 148)]
        
        try dataSource.syncHoldings(updated)
        
        let result = try dataSource.fetchHoldings()
        XCTAssertEqual(result.count, 1)
        XCTAssertEqual(result.first?.symbol, "AAPL")
    }
    
    func testDeleteItem() throws {
        let dto = UserHoldingDTO(symbol: "AAPL",
                                 quantity: 10,
                                 ltp: 150,
                                 avgPrice: 140,
                                 close: 148,)
        
        dataSource.add(holding: dto)
        
        let holding = try dataSource.fetchHoldings().first!
        dataSource.deleteItem(holdingCD: holding)
        
        let result = try dataSource.fetchHoldings()
        XCTAssertTrue(result.isEmpty)
    }
    
    func testClear() throws {
        let holdings = [
            UserHoldingDTO(symbol: "AAPL", quantity: 10, ltp: 150, avgPrice: 140, close: 148),
            UserHoldingDTO(symbol: "GOOG", quantity: 5, ltp: 2800, avgPrice: 2700, close: 2750)
        ]
        
        try dataSource.syncHoldings(holdings)
        dataSource.clear()
        
        let result = try dataSource.fetchHoldings()
        XCTAssertTrue(result.isEmpty)
    }
}
