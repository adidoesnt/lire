import Testing

@testable import BookCore

struct BookCoreTests {
    @Test func moduleIsLinked() {
        #expect(BookCore.name == "BookCore")
    }
}
