import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversionDate: Hashable, Sendable, JSON.Coded {
        @Named("Month")
        public var month: Int64?
        @Named("Year")
        public var year: Int64?

        public init(month: Int64? = nil, year: Int64? = nil) {
            self.month = month
            self.year = year
        }
    }
}
