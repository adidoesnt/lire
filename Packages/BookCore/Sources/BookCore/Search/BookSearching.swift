/// Finds books by text or ISBN. Returns plain values and never touches SwiftData.
public protocol BookSearching: Sendable {
    /// Searches by title or author. Pass `nil` for the first page, then the previous page's `next`.
    func search(_ query: String, after cursor: SearchCursor?) async throws -> SearchPage

    /// Looks up one edition by ISBN.
    func lookup(isbn: String) async throws -> BookResult?
}
