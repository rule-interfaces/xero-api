public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrialBalanceAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("accountType")
        public var accountType: String?
        @Named("accountCode")
        public var accountCode: String?
        @Named("accountClass")
        public var accountClass: String?
        public var status: String?
        @Named("reportingCode")
        public var reportingCode: String?
        @Named("accountName")
        public var accountName: String?
        public var balance: Xero.Finance.TrialBalanceEntry?
        @Named("signedBalance")
        public var signedBalance: Double?
        @Named("accountMovement")
        public var accountMovement: Xero.Finance.TrialBalanceMovement?

        public init(
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountType: String? = nil,
            accountCode: String? = nil,
            accountClass: String? = nil,
            status: String? = nil,
            reportingCode: String? = nil,
            accountName: String? = nil,
            balance: Xero.Finance.TrialBalanceEntry? = nil,
            signedBalance: Double? = nil,
            accountMovement: Xero.Finance.TrialBalanceMovement? = nil
        ) {
            self.accountId = accountId
            self.accountType = accountType
            self.accountCode = accountCode
            self.accountClass = accountClass
            self.status = status
            self.reportingCode = reportingCode
            self.accountName = accountName
            self.balance = balance
            self.signedBalance = signedBalance
            self.accountMovement = accountMovement
        }
    }
}
