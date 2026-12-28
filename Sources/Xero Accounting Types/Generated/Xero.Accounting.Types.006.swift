import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchPayments: Hashable, Sendable, JSON.Coded {
        @Named("BatchPayments")
        public var batchPayments: [Xero.Accounting.BatchPayment]?

        public init(batchPayments: [Xero.Accounting.BatchPayment]? = nil) {
            self.batchPayments = batchPayments
        }
    }
}
