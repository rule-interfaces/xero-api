import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountName")
        public var accountName: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("sortCode")
        public var sortCode: String

        public init(accountName: String, accountNumber: String, sortCode: String) {
            self.accountName = accountName
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}
