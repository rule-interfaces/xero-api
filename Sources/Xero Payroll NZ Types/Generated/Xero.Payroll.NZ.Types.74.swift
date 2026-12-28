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
    public struct EmployeeWorkingPatternWithWorkingWeeks: Hashable, Sendable, JSON.Coded {
        @Named("payeeWorkingPatternID")
        public var payeeWorkingPatternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("effectiveFrom")
        public var effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("workingWeeks")
        public var workingWeeks: [Xero.Payroll.NZ.WorkingWeek]?

        public init(payeeWorkingPatternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, workingWeeks: [Xero.Payroll.NZ.WorkingWeek]? = nil) {
            self.payeeWorkingPatternId = payeeWorkingPatternId
            self.effectiveFrom = effectiveFrom
            self.workingWeeks = workingWeeks
        }
    }
}
