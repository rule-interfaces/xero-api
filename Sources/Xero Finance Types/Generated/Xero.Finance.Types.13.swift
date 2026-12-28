import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashflowActivity: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var total: Double?
        @Named("cashflowTypes")
        public var cashflowTypes: [Xero.Finance.CashflowType]?

        public init(name: String? = nil, total: Double? = nil, cashflowTypes: [Xero.Finance.CashflowType]? = nil) {
            self.name = name
            self.total = total
            self.cashflowTypes = cashflowTypes
        }
    }
}
