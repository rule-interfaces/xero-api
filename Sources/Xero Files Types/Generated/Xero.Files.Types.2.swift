import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        @Named("TotalCount")
        public var totalCount: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PerPage")
        public var perPage: Int64?
        @Named("Items")
        public var items: [Xero.Files.FileObject]?

        public init(totalCount: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, items: [Xero.Files.FileObject]? = nil) {
            self.totalCount = totalCount
            self.page = page
            self.perPage = perPage
            self.items = items
        }
    }
}
