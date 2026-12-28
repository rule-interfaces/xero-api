import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prepayments: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Prepayments")
        public var prepayments: [Xero.Accounting.Prepayment]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, prepayments: [Xero.Accounting.Prepayment]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.prepayments = prepayments
        }
    }
}
