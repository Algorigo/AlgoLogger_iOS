import XCTest
import Foundation
@testable import AlgoLoggerAWS

final class CloudWatchLogTests: XCTestCase {
    func testSizeIncludesOverheadAndUsesWholeUTF8Scalars() throws {
        let date = Date(timeIntervalSince1970: 42)
        let text = "A한🔔"
        let full = try LogDatabase.LogData(message: text, timestamp: date)
        XCTAssertEqual(full.size, 34)
        for (budget, prefix) in [(26, ""), (27, "A"), (29, "A"), (30, "A한"), (33, "A한"), (34, text)] {
            let event = try LogDatabase.LogData(message: text, timestamp: date, maxSize: budget)
            XCTAssertEqual(event.message, prefix)
            XCTAssertEqual(event.timestamp, date)
            XCTAssertEqual(event.size, prefix.utf8.count + 26)
            XCTAssertLessThanOrEqual(event.size, budget)
        }
    }

    func testInvalidSizeThrowsInsteadOfIndexingOutsideData() {
        XCTAssertThrowsError(try LogDatabase.LogData(message: "test", timestamp: Date(), maxSize: 25))
    }

    func testPrefixAndPagination() async throws {
        let missing = try await cloudWatchNameExists("a") { _ in (["ab"], nil) }
        XCTAssertFalse(missing)
        var calls = 0
        let found = try await cloudWatchNameExists("a") { cursor in
            calls += 1
            return cursor == nil ? ([], "second") : (["a"], nil)
        }
        XCTAssertTrue(found)
        XCTAssertEqual(calls, 2)
    }

    func testRepeatedCursorFails() async throws {
        do {
            _ = try await cloudWatchNameExists("a") { _ in ([], "same") }
            XCTFail("A repeated cursor must stop pagination")
        } catch CloudWatchLookupError.repeatedCursor {
            return
        }
    }
}
