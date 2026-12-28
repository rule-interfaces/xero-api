import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        @Named("StatementText")
        public var statementText: String?
        @Named("AccountName")
        public var accountName: String?
        @Named("BSB")
        public var bsb: String?
        @Named("AccountNumber")
        public var accountNumber: String?
        @Named("Remainder")
        public var remainder: Bool?
        @Named("Amount")
        public var amount: Double?

        public init(statementText: String? = nil, accountName: String? = nil, bsb: String? = nil, accountNumber: String? = nil, remainder: Bool? = nil, amount: Double? = nil) {
            self.statementText = statementText
            self.accountName = accountName
            self.bsb = bsb
            self.accountNumber = accountNumber
            self.remainder = remainder
            self.amount = amount
        }
    }
}
