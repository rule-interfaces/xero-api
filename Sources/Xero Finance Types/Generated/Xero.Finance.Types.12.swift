import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashBalance: Hashable, Sendable, JSON.Coded {
        @Named("openingCashBalance")
        public var openingCashBalance: Double?
        @Named("closingCashBalance")
        public var closingCashBalance: Double?
        @Named("netCashMovement")
        public var netCashMovement: Double?

        public init(openingCashBalance: Double? = nil, closingCashBalance: Double? = nil, netCashMovement: Double? = nil) {
            self.openingCashBalance = openingCashBalance
            self.closingCashBalance = closingCashBalance
            self.netCashMovement = netCashMovement
        }
    }
}
