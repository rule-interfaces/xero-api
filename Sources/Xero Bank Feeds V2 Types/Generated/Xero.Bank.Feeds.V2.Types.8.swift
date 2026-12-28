import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Bank.Feeds.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var page: Int32?
        @Named("pageCount")
        public var pageCount: Int32?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("itemCount")
        public var itemCount: Int32?

        public init(page: Int32? = nil, pageCount: Int32? = nil, pageSize: Int32? = nil, itemCount: Int32? = nil) {
            self.page = page
            self.pageCount = pageCount
            self.pageSize = pageSize
            self.itemCount = itemCount
        }
    }
}
