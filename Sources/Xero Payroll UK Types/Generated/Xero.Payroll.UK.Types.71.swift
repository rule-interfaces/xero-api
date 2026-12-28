public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveType: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("isPaidLeave")
        public var isPaidLeave: Bool
        @Named("showOnPayslip")
        public var showOnPayslip: Bool
        @Named("leaveID")
        public var leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("isActive")
        public var isActive: Bool?
        @Named("isStatutoryLeave")
        public var isStatutoryLeave: Bool?

        public init(
            name: String,
            isPaidLeave: Bool,
            showOnPayslip: Bool,
            leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isActive: Bool? = nil,
            isStatutoryLeave: Bool? = nil
        ) {
            self.name = name
            self.isPaidLeave = isPaidLeave
            self.showOnPayslip = showOnPayslip
            self.leaveId = leaveId
            self.leaveTypeId = leaveTypeId
            self.updatedDateUtc = updatedDateUtc
            self.isActive = isActive
            self.isStatutoryLeave = isStatutoryLeave
        }
    }
}
