import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payments: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Payments")
        public var payments: [Xero.Accounting.Payment]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, payments: [Xero.Accounting.Payment]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.payments = payments
        }
    }
}
