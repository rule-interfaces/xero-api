import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Overpayments: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Overpayments")
        public var overpayments: [Xero.Accounting.Overpayment]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, overpayments: [Xero.Accounting.Overpayment]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.overpayments = overpayments
        }
    }
}
