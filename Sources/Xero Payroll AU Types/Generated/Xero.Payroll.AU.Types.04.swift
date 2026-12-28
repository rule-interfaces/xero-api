public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveApplication: Hashable, Sendable, JSON.Coded {
        @Named("LeaveApplicationID")
        public var leaveApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("EmployeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("LeaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Title")
        public var title: String?
        @Named("StartDate")
        public var startDate: String?
        @Named("EndDate")
        public var endDate: String?
        @Named("Description")
        public var description: String?
        @Named("PayOutType")
        public var payOutType: Xero.Payroll.AU.LeaveApplication.PayOutType?
        @Named("LeavePeriods")
        public var leavePeriods: [Xero.Payroll.AU.LeavePeriod]?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("ValidationErrors")
        public var validationErrors: [Xero.Payroll.AU.ValidationError]?

        public init(
            leaveApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            title: String? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            description: String? = nil,
            payOutType: Xero.Payroll.AU.LeaveApplication.PayOutType? = nil,
            leavePeriods: [Xero.Payroll.AU.LeavePeriod]? = nil,
            updatedDateUtc: String? = nil,
            validationErrors: [Xero.Payroll.AU.ValidationError]? = nil
        ) {
            self.leaveApplicationId = leaveApplicationId
            self.employeeId = employeeId
            self.leaveTypeId = leaveTypeId
            self.title = title
            self.startDate = startDate
            self.endDate = endDate
            self.description = description
            self.payOutType = payOutType
            self.leavePeriods = leavePeriods
            self.updatedDateUtc = updatedDateUtc
            self.validationErrors = validationErrors
        }
    }
}

extension Xero.Payroll.AU.LeaveApplication.PayOutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "CASHED_OUT": .cashedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .cashedOut: "CASHED_OUT"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.LeaveApplication {
    public enum PayOutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case cashedOut
        case other(String)
    }
}
