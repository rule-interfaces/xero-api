import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentTerm: Hashable, Sendable, JSON.Coded {
        @Named("Bills")
        public var bills: Xero.Accounting.Bill?
        @Named("Sales")
        public var sales: Xero.Accounting.Bill?

        public init(bills: Xero.Accounting.Bill? = nil, sales: Xero.Accounting.Bill? = nil) {
            self.bills = bills
            self.sales = sales
        }
    }
}
