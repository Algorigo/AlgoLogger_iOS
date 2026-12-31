enum CloudWatchLookupError: Error {
    case repeatedCursor
}

/// A prefix-only match on one page does not establish that the requested
/// destination exists. Follow the cursor even if the page contains no names.
func cloudWatchNameExists(
    _ name: String,
    page: (String?) async throws -> ([String], String?)
) async throws -> Bool {
    var cursor: String?
    var seen = Set<String>()
    while true {
        let (names, next) = try await page(cursor)
        if names.contains(name) { return true }
        guard let next else { return false }
        guard seen.insert(next).inserted else { throw CloudWatchLookupError.repeatedCursor }
        cursor = next
    }
}
