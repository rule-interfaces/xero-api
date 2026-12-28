public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountingDateRange: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
