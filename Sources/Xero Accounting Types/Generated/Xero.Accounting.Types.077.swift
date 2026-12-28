import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchPaymentDetails: Hashable, Sendable, JSON.Coded {
        @Named("BankAccountNumber")
        public var bankAccountNumber: String?
        @Named("BankAccountName")
        public var bankAccountName: String?
        @Named("Details")
        public var details: String?
        @Named("Code")
        public var code: String?
        @Named("Reference")
        public var reference: String?

        public init(bankAccountNumber: String? = nil, bankAccountName: String? = nil, details: String? = nil, code: String? = nil, reference: String? = nil) {
            self.bankAccountNumber = bankAccountNumber
            self.bankAccountName = bankAccountName
            self.details = details
            self.code = code
            self.reference = reference
        }
    }
}
