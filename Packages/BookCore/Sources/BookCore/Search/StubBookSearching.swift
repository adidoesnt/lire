import Foundation

/// A fake `BookSearching` for previews and tests, and for building the library before the real client exists.
///
/// Returns every match in a single page. `lookup(isbn:)` expects a normalized ISBN-13.
public struct StubBookSearching: BookSearching {
    public var books: [BookResult]

    public init(books: [BookResult] = StubBookSearching.sampleBooks) {
        self.books = books
    }

    public func search(_ query: String, after cursor: SearchCursor?) async throws -> SearchPage {
        let query = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty, cursor == nil else { return SearchPage(results: [], next: nil) }
        let matches = books.filter { book in
            book.title.localizedCaseInsensitiveContains(query)
                || book.authors.contains { $0.localizedCaseInsensitiveContains(query) }
        }
        return SearchPage(results: matches, next: nil)
    }

    public func lookup(isbn: String) async throws -> BookResult? {
        books.first { $0.edition?.isbn13 == isbn }
    }

    /// One book with a work ID, one with only an ISBN, and one with two authors and no edition.
    public static let sampleBooks: [BookResult] = [
        BookResult(
            openLibraryWorkID: "OL893415W",
            title: "Dune",
            authors: ["Frank Herbert"],
            firstPublishYear: 1965,
            edition: EditionResult(isbn13: "9780441013593", publisher: "Ace", pageCount: 528)
        ),
        BookResult(
            title: "The Left Hand of Darkness",
            authors: ["Ursula K. Le Guin"],
            firstPublishYear: 1969,
            edition: EditionResult(isbn13: "9780441478125", publisher: "Ace")
        ),
        BookResult(
            title: "Good Omens",
            authors: ["Terry Pratchett", "Neil Gaiman"],
            firstPublishYear: 1990
        ),
    ]
}
