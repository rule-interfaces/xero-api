import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("Items")
        public var items: [Xero.Accounting.Item]?

        public init(items: [Xero.Accounting.Item]? = nil) {
            self.items = items
        }
    }
}
