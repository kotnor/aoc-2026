import XCTest

@testable import AdventOfCode

// Make a copy of this file for every day to ensure the provided smoke tests
// pass.
final class Day02Tests: XCTestCase {
    // Smoke test data provided in the challenge question
    let testData = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """

    func testPart1() throws {
        XCTAssertEqual(Day02(data: "roygbv").part1() as! Int, 11)
        XCTAssertEqual(Day02(data: "vbgyor").part1() as! Int, 30)
        XCTAssertEqual(Day02(data: "vvvvvv").part1() as! Int, 35)
    }

    func testPart2() throws {
        XCTAssertEqual(Day02(data: "vrvbvg").part2() as! Int, 33)
        XCTAssertEqual(Day02(data: "groovyyoyo").part2() as! Int, 55)
        XCTAssertEqual(Day02(data: "roygbvroygbvroygbv").part2() as! Int, 103)
    }
}
