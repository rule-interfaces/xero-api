import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purchase: Hashable, Sendable, JSON.Coded {
        @Named("UnitPrice")
        public var unitPrice: Double?
        @Named("AccountCode")
        public var accountCode: String?
        @Named("COGSAccountCode")
        public var cogsAccountCode: String?
        @Named("TaxType")
        public var taxType: String?

        public init(unitPrice: Double? = nil, accountCode: String? = nil, cogsAccountCode: String? = nil, taxType: String? = nil) {
            self.unitPrice = unitPrice
            self.accountCode = accountCode
            self.cogsAccountCode = cogsAccountCode
            self.taxType = taxType
        }
    }
}
