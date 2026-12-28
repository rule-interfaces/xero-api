public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfitAndLossResponse: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("netProfitLoss")
        public var netProfitLoss: Double?
        public var revenue: Xero.Finance.PnlAccountClass?
        public var expense: Xero.Finance.PnlAccountClass?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            netProfitLoss: Double? = nil,
            revenue: Xero.Finance.PnlAccountClass? = nil,
            expense: Xero.Finance.PnlAccountClass? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.netProfitLoss = netProfitLoss
            self.revenue = revenue
            self.expense = expense
        }
    }
}
