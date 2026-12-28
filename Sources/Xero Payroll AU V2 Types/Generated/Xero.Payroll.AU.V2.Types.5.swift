import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageCount")
        public var pageCount: Int64?
        @Named("itemCount")
        public var itemCount: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil, pageCount: Int64? = nil, itemCount: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
            self.pageCount = pageCount
            self.itemCount = itemCount
        }
    }
}
