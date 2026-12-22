import Testing

@testable import BookCore

struct StubBookSearchingTests {
    let search = StubBookSearching()

    @Test func findsByTitle() async throws {
        let page = try await search.search("dune", after: nil)
        #expect(page.results.map(\.title) == ["Dune"])
        #expect(page.next == nil)
    }

    @Test func findsByAnyAuthor() async throws {
        let page = try await search.search("gaiman", after: nil)
        #expect(page.results.map(\.title) == ["Good Omens"])
    }

    @Test func blankQueryReturnsNothing() async throws {
        let page = try await search.search("   ", after: nil)
        #expect(page.results.isEmpty)
    }

    @Test func looksUpByISBN() async throws {
        let book = try await search.lookup(isbn: "9780441013593")
        #expect(book?.title == "Dune")
    }

    @Test func unknownISBNReturnsNil() async throws {
        let book = try await search.lookup(isbn: "9780000000002")
        #expect(book == nil)
    }
}
