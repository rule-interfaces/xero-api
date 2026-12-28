public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankStatementAccountingResponse: Hashable, Sendable, JSON.Coded {
        @Named("bankAccountId")
        public var bankAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("bankAccountName")
        public var bankAccountName: String?
        @Named("bankAccountCurrencyCode")
        public var bankAccountCurrencyCode: String?
        public var statements: [Xero.Finance.StatementResponse]?

        public init(
            bankAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            bankAccountName: String? = nil,
            bankAccountCurrencyCode: String? = nil,
            statements: [Xero.Finance.StatementResponse]? = nil
        ) {
            self.bankAccountId = bankAccountId
            self.bankAccountName = bankAccountName
            self.bankAccountCurrencyCode = bankAccountCurrencyCode
            self.statements = statements
        }
    }
}
