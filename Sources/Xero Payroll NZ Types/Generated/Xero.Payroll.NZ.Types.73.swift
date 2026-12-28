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
    public struct EmployeeWorkingPattern: Hashable, Sendable, JSON.Coded {
        @Named("payeeWorkingPatternID")
        public var payeeWorkingPatternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("effectiveFrom")
        public var effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(payeeWorkingPatternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.payeeWorkingPatternId = payeeWorkingPatternId
            self.effectiveFrom = effectiveFrom
        }
    }
}
