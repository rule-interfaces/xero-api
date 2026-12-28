public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashflowResponse: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("cashBalance")
        public var cashBalance: Xero.Finance.CashBalance?
        @Named("cashflowActivities")
        public var cashflowActivities: [Xero.Finance.CashflowActivity]?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            cashBalance: Xero.Finance.CashBalance? = nil,
            cashflowActivities: [Xero.Finance.CashflowActivity]? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.cashBalance = cashBalance
            self.cashflowActivities = cashflowActivities
        }
    }
}
