public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveAccrualLine: Hashable, Sendable, JSON.Coded {
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("numberOfUnits")
        public var numberOfUnits: Double?

        public init(leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, numberOfUnits: Double? = nil) {
            self.leaveTypeId = leaveTypeId
            self.numberOfUnits = numberOfUnits
        }
    }
}
