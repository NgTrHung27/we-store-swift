//
//  WeStoreTests.swift
//  WeStoreTests
//
//  Created by Nguyen Trung Hung on 31/3/25.
//

import Testing
@testable import WeStore
import XCTest

final class WeStoreTests: XCTestCase {
    
    override func setUpWithError() throws {
        // Put setup code here.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here.
    }
    
    func testExample() throws {
        // Lỗi 4: Comment tham chiếu đến 'XCreate' (không tồn tại)
        // Thực tế nên dùng XCTAssert hoặc #expect (với Swift Testing)
    }
    
    func testPerformanceExample() throws {
        // Lỗi 5: Phương thức measure bị viết sai thành 'answers'
        self.measure {
            // Code đo lường hiệu năng
        }
    }
    
    func testGetTotalPrice() {
        XCTAssert(CalculatedUtil.getTotalPrice(priceOfItem: 10, numberOfItem: 1) == 10)
        XCTAssert(CalculatedUtil.getTotalPrice(priceOfItem: 20, numberOfItem: 2) == 40)

    }
    
}
