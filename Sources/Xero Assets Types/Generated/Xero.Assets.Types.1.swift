public import JSON
public import JSON_Macros

extension Xero.Assets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assets: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Assets.Pagination?
        public var items: [Xero.Assets.Asset]?

        public init(pagination: Xero.Assets.Pagination? = nil, items: [Xero.Assets.Asset]? = nil) {
            self.pagination = pagination
            self.items = items
        }
    }
}
