import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayItems: Hashable, Sendable, JSON.Coded {
        @Named("PayItems")
        public var payItems: Xero.Payroll.AU.PayItem?

        public init(payItems: Xero.Payroll.AU.PayItem? = nil) {
            self.payItems = payItems
        }
    }
}
