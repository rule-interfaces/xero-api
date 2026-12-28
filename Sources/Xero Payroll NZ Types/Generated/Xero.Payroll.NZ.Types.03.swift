public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeOpeningBalance: Hashable, Sendable, JSON.Coded {
        @Named("periodEndDate")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("daysPaid")
        public var daysPaid: Int32?
        @Named("unpaidWeeks")
        public var unpaidWeeks: Int32?
        @Named("grossEarnings")
        public var grossEarnings: Double?

        public init(periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, daysPaid: Int32? = nil, unpaidWeeks: Int32? = nil, grossEarnings: Double? = nil) {
            self.periodEndDate = periodEndDate
            self.daysPaid = daysPaid
            self.unpaidWeeks = unpaidWeeks
            self.grossEarnings = grossEarnings
        }
    }
}
