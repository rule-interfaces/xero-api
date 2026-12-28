public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employment: Hashable, Sendable, JSON.Coded {
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("engagementType")
        public var engagementType: String
        @Named("payRunCalendarID")
        public var payRunCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("fixedTermEndDate")
        public var fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            engagementType: String,
            payRunCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.payrollCalendarId = payrollCalendarId
            self.startDate = startDate
            self.engagementType = engagementType
            self.payRunCalendarId = payRunCalendarId
            self.fixedTermEndDate = fixedTermEndDate
        }
    }
}
