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
    public struct EmployeeLeave: Hashable, Sendable, JSON.Coded {
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("leaveID")
        public var leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var periods: [Xero.Payroll.NZ.LeavePeriod]?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            description: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            periods: [Xero.Payroll.NZ.LeavePeriod]? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.leaveTypeId = leaveTypeId
            self.description = description
            self.startDate = startDate
            self.endDate = endDate
            self.leaveId = leaveId
            self.periods = periods
            self.updatedDateUtc = updatedDateUtc
        }
    }
}
