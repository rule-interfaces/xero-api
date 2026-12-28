public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashValidationResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("statementBalance")
        public var statementBalance: Xero.Finance.StatementBalanceResponse?
        @Named("statementBalanceDate")
        public var statementBalanceDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("bankStatement")
        public var bankStatement: Xero.Finance.BankStatementResponse?
        @Named("cashAccount")
        public var cashAccount: Xero.Finance.CashAccountResponse?

        public init(
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            statementBalance: Xero.Finance.StatementBalanceResponse? = nil,
            statementBalanceDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            bankStatement: Xero.Finance.BankStatementResponse? = nil,
            cashAccount: Xero.Finance.CashAccountResponse? = nil
        ) {
            self.accountId = accountId
            self.statementBalance = statementBalance
            self.statementBalanceDate = statementBalanceDate
            self.bankStatement = bankStatement
            self.cashAccount = cashAccount
        }
    }
}
