import XCTest
@testable import Starter

final class StarterTests: XCTestCase {
    func testCounterStartsAtZeroAndIncrements() {
        var counter = Counter()
        XCTAssertEqual(counter.value, 0)
        counter.increment()
        XCTAssertEqual(counter.value, 1)
    }
}
