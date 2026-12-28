public import JSON
public import JSON_Macros

extension Xero.Bank.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statements: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Bank.Feeds.Pagination?
        public var items: [Xero.Bank.Feeds.Statement]?

        public init(pagination: Xero.Bank.Feeds.Pagination? = nil, items: [Xero.Bank.Feeds.Statement]? = nil) {
            self.pagination = pagination
            self.items = items
        }
    }
}
