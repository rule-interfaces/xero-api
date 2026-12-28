public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBalance: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var balance: Xero.Account.Data.LedgerDecimal
        @Named("signedBalance")
        public var signedBalance: Double
        public var account: Xero.Account.Data.Account

        public init(
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            balance: Xero.Account.Data.LedgerDecimal,
            signedBalance: Double,
            account: Xero.Account.Data.Account
        ) {
            self.accountId = accountId
            self.date = date
            self.balance = balance
            self.signedBalance = signedBalance
            self.account = account
        }
    }
}
