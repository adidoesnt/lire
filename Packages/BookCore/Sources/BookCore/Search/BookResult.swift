import Foundation

/// A book returned by search. A plain value: nothing is saved until the user adds it to a shelf.
public struct BookResult: Sendable, Hashable {
    public var openLibraryWorkID: String?
    public var title: String
    public var authors: [String]
    public var firstPublishYear: Int?
    public var coverURL: URL?
    /// Set by ISBN lookup and scans.
    public var edition: EditionResult?

    public init(
        openLibraryWorkID: String? = nil,
        title: String,
        authors: [String] = [],
        firstPublishYear: Int? = nil,
        coverURL: URL? = nil,
        edition: EditionResult? = nil
    ) {
        self.openLibraryWorkID = openLibraryWorkID
        self.title = title
        self.authors = authors
        self.firstPublishYear = firstPublishYear
        self.coverURL = coverURL
        self.edition = edition
    }
}

/// A specific printing of a `BookResult`.
public struct EditionResult: Sendable, Hashable {
    public var isbn13: String?
    public var openLibraryEditionID: String?
    public var googleBooksID: String?
    public var publisher: String?
    public var publishYear: Int?
    public var pageCount: Int?
    public var coverURL: URL?

    public init(
        isbn13: String? = nil,
        openLibraryEditionID: String? = nil,
        googleBooksID: String? = nil,
        publisher: String? = nil,
        publishYear: Int? = nil,
        pageCount: Int? = nil,
        coverURL: URL? = nil
    ) {
        self.isbn13 = isbn13
        self.openLibraryEditionID = openLibraryEditionID
        self.googleBooksID = googleBooksID
        self.publisher = publisher
        self.publishYear = publishYear
        self.pageCount = pageCount
        self.coverURL = coverURL
    }
}
