import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountsReceivable: Hashable, Sendable, JSON.Coded {
        @Named("Outstanding")
        public var outstanding: Double?
        @Named("Overdue")
        public var overdue: Double?

        public init(outstanding: Double? = nil, overdue: Double? = nil) {
            self.outstanding = outstanding
            self.overdue = overdue
        }
    }
}
