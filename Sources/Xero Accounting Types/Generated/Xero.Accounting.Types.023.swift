import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNotes: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("CreditNotes")
        public var creditNotes: [Xero.Accounting.CreditNote]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, creditNotes: [Xero.Accounting.CreditNote]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.creditNotes = creditNotes
        }
    }
}
