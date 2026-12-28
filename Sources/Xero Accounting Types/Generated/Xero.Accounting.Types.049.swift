import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quotes: Hashable, Sendable, JSON.Coded {
        @Named("Quotes")
        public var quotes: [Xero.Accounting.Quote]?

        public init(quotes: [Xero.Accounting.Quote]? = nil) {
            self.quotes = quotes
        }
    }
}
