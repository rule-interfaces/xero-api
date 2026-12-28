public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceSheetAccountDetail: Hashable, Sendable, JSON.Coded {
        public var code: String?
        @Named("accountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        @Named("reportingCode")
        public var reportingCode: String?
        public var total: Double?

        public init(code: String? = nil, accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil, reportingCode: String? = nil, total: Double? = nil) {
            self.code = code
            self.accountId = accountId
            self.name = name
            self.reportingCode = reportingCode
            self.total = total
        }
    }
}
