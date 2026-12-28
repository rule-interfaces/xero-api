public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountMovement: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("dateRange")
        public var dateRange: Xero.Account.Data.AccountingDateRange
        public var debits: Double
        public var credits: Double
        public var movement: Xero.Account.Data.LedgerDecimal
        @Named("signedMovement")
        public var signedMovement: Double
        public var account: Xero.Account.Data.Account
        @Named("taxDebits")
        public var taxDebits: Double?
        @Named("taxCredits")
        public var taxCredits: Double?
        @Named("signedTaxMovement")
        public var signedTaxMovement: Double?

        public init(
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            dateRange: Xero.Account.Data.AccountingDateRange,
            debits: Double,
            credits: Double,
            movement: Xero.Account.Data.LedgerDecimal,
            signedMovement: Double,
            account: Xero.Account.Data.Account,
            taxDebits: Double? = nil,
            taxCredits: Double? = nil,
            signedTaxMovement: Double? = nil
        ) {
            self.accountId = accountId
            self.dateRange = dateRange
            self.debits = debits
            self.credits = credits
            self.movement = movement
            self.signedMovement = signedMovement
            self.account = account
            self.taxDebits = taxDebits
            self.taxCredits = taxCredits
            self.signedTaxMovement = signedTaxMovement
        }
    }
}
