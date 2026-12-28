public import JSON
public import JSON_Macros

extension Xero.Bank.Feeds.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkFeedConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Xero.Bank.Feeds.V2.BulkFeedConnectionResult]?

        public init(items: [Xero.Bank.Feeds.V2.BulkFeedConnectionResult]? = nil) {
            self.items = items
        }
    }
}
