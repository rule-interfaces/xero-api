import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoices: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Invoices")
        public var invoices: [Xero.Accounting.Invoice]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, invoices: [Xero.Accounting.Invoice]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.invoices = invoices
        }
    }
}
