public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashflowAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("accountType")
        public var accountType: String?
        @Named("accountClass")
        public var accountClass: String?
        public var code: String?
        public var name: String?
        @Named("reportingCode")
        public var reportingCode: String?
        public var total: Double?

        public init(
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountType: String? = nil,
            accountClass: String? = nil,
            code: String? = nil,
            name: String? = nil,
            reportingCode: String? = nil,
            total: Double? = nil
        ) {
            self.accountId = accountId
            self.accountType = accountType
            self.accountClass = accountClass
            self.code = code
            self.name = name
            self.reportingCode = reportingCode
            self.total = total
        }
    }
}
