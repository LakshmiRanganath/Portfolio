//
//  HoldingsRemoteDataSourceTests.swift
//  Portfolio
//
//  Created by Lakshmi Ranganatha Hema on 18/12/25.
//


import XCTest
@testable import Portfolio

final class HoldingsRemoteDataSourceTests: XCTestCase {
    
    private var sut: TestableHoldingsRemoteDataSource!
    
    override func setUp() {
        super.setUp()
        
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: config)
        
        sut = TestableHoldingsRemoteDataSource(session: session)
    }
    
    override func tearDown() {
        sut = nil
        MockURLProtocol.requestHandler = nil
        super.tearDown()
    }
    
    func test_fetchHoldingsDTO_success() async throws {
        let json = """
        {
            "data": {
                "userHolding": [
                    {
                        "symbol": "TCS",
                        "quantity": 10,
                        "ltp": 3200,
                        "avgPrice": 3000,
                        "close": 3100
                    }
                ]
            }
        }
        """.data(using: .utf8)!

        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: request.url!,
                                           statusCode: 200,
                                           httpVersion: nil,
                                           headerFields: nil)!
            return (response, json)
        }

        let response = try await sut.fetchHoldingsDTO()

        XCTAssertEqual(response.data.userHolding.count, 1)
        XCTAssertEqual(response.data.userHolding.first?.symbol, "TCS")
        XCTAssertEqual(response.data.userHolding.first?.quantity, 10)
    }
    
    func test_fetchHoldingsDTO_failure() async {
        MockURLProtocol.requestHandler = { _ in
            throw URLError(.notConnectedToInternet)
        }
        do {
            _ = try await sut.fetchHoldingsDTO()
            XCTFail("Expected error to be thrown")
        } catch {
            XCTAssertTrue(error is URLError)
        }
    }
}
