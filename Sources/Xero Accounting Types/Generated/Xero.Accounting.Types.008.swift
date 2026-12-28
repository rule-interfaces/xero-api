import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankTransactions: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("BankTransactions")
        public var bankTransactions: [Xero.Accounting.BankTransaction]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, bankTransactions: [Xero.Accounting.BankTransaction]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.bankTransactions = bankTransactions
        }
    }
}
