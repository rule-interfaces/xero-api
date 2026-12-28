public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrialBalanceResponse: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var accounts: [Xero.Finance.TrialBalanceAccount]?

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, accounts: [Xero.Finance.TrialBalanceAccount]? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.accounts = accounts
        }
    }
}
