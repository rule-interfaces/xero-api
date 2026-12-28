public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("reportingCode")
        public var reportingCode: String?
        @Named("lineAmount")
        public var lineAmount: Double?
        @Named("accountType")
        public var accountType: String?

        public init(accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, reportingCode: String? = nil, lineAmount: Double? = nil, accountType: String? = nil) {
            self.accountId = accountId
            self.reportingCode = reportingCode
            self.lineAmount = lineAmount
            self.accountType = accountType
        }
    }
}
