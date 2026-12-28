import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperFunds: Hashable, Sendable, JSON.Coded {
        @Named("SuperFunds")
        public var superFunds: [Xero.Payroll.AU.SuperFund]?

        public init(superFunds: [Xero.Payroll.AU.SuperFund]? = nil) {
            self.superFunds = superFunds
        }
    }
}
