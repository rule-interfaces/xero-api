import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentServices: Hashable, Sendable, JSON.Coded {
        @Named("PaymentServices")
        public var paymentServices: [Xero.Accounting.PaymentService]?

        public init(paymentServices: [Xero.Accounting.PaymentService]? = nil) {
            self.paymentServices = paymentServices
        }
    }
}
