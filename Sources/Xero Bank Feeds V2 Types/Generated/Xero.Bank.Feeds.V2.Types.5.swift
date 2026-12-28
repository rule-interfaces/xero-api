public import JSON
public import JSON_Macros

extension Xero.Bank.Feeds.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PagedFeedConnections: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Bank.Feeds.V2.Pagination?
        public var items: [Xero.Bank.Feeds.V2.FeedConnection]?

        public init(pagination: Xero.Bank.Feeds.V2.Pagination? = nil, items: [Xero.Bank.Feeds.V2.FeedConnection]? = nil) {
            self.pagination = pagination
            self.items = items
        }
    }
}
