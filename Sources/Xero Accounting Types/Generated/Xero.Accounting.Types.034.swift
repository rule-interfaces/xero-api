import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedTransactions: Hashable, Sendable, JSON.Coded {
        @Named("LinkedTransactions")
        public var linkedTransactions: [Xero.Accounting.LinkedTransaction]?

        public init(linkedTransactions: [Xero.Accounting.LinkedTransaction]? = nil) {
            self.linkedTransactions = linkedTransactions
        }
    }
}
