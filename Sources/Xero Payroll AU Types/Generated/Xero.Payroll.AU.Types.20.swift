import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperFundProducts: Hashable, Sendable, JSON.Coded {
        @Named("SuperFundProducts")
        public var superFundProducts: [Xero.Payroll.AU.SuperFundProduct]?

        public init(superFundProducts: [Xero.Payroll.AU.SuperFundProduct]? = nil) {
            self.superFundProducts = superFundProducts
        }
    }
}
