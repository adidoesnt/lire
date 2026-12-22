/// Where the next page of a search starts. Opaque outside BookCore: pass it back to `search(_:after:)`.
public struct SearchCursor: Sendable, Hashable {
    enum Position: Sendable, Hashable {
        case openLibrary(page: Int)
        case googleBooks(startIndex: Int)
    }

    let query: String
    let position: Position
}

/// One page of search results.
public struct SearchPage: Sendable, Hashable {
    public var results: [BookResult]
    /// `nil` when there are no more pages.
    public var next: SearchCursor?

    public init(results: [BookResult], next: SearchCursor?) {
        self.results = results
        self.next = next
    }
}
