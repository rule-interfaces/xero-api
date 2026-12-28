import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperFundProduct: Hashable, Sendable, JSON.Coded {
        @Named("ABN")
        public var abn: String?
        @Named("USI")
        public var usi: String?
        @Named("SPIN")
        public var spin: String?
        @Named("ProductName")
        public var productName: String?

        public init(abn: String? = nil, usi: String? = nil, spin: String? = nil, productName: String? = nil) {
            self.abn = abn
            self.usi = usi
            self.spin = spin
            self.productName = productName
        }
    }
}
