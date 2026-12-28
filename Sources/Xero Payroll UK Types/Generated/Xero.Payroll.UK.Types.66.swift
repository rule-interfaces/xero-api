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
    public struct EmployeeStatutorySickLeave: Hashable, Sendable, JSON.Coded {
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("workPattern")
        public var workPattern: [String]
        @Named("isPregnancyRelated")
        public var isPregnancyRelated: Bool
        @Named("sufficientNotice")
        public var sufficientNotice: Bool
        @Named("statutoryLeaveID")
        public var statutoryLeaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: String?
        public var status: String?
        @Named("isEntitled")
        public var isEntitled: Bool?
        @Named("entitlementWeeksRequested")
        public var entitlementWeeksRequested: Double?
        @Named("entitlementWeeksQualified")
        public var entitlementWeeksQualified: Double?
        @Named("entitlementWeeksRemaining")
        public var entitlementWeeksRemaining: Double?
        @Named("overlapsWithOtherLeave")
        public var overlapsWithOtherLeave: Bool?
        @Named("entitlementFailureReasons")
        public var entitlementFailureReasons: [Xero.Payroll.UK.EmployeeStatutorySickLeave.EntitlementFailureReasons]?

        public init(
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            workPattern: [String],
            isPregnancyRelated: Bool,
            sufficientNotice: Bool,
            statutoryLeaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: String? = nil,
            status: String? = nil,
            isEntitled: Bool? = nil,
            entitlementWeeksRequested: Double? = nil,
            entitlementWeeksQualified: Double? = nil,
            entitlementWeeksRemaining: Double? = nil,
            overlapsWithOtherLeave: Bool? = nil,
            entitlementFailureReasons: [Xero.Payroll.UK.EmployeeStatutorySickLeave.EntitlementFailureReasons]? = nil
        ) {
            self.employeeId = employeeId
            self.leaveTypeId = leaveTypeId
            self.startDate = startDate
            self.endDate = endDate
            self.workPattern = workPattern
            self.isPregnancyRelated = isPregnancyRelated
            self.sufficientNotice = sufficientNotice
            self.statutoryLeaveId = statutoryLeaveId
            self.type = type
            self.status = status
            self.isEntitled = isEntitled
            self.entitlementWeeksRequested = entitlementWeeksRequested
            self.entitlementWeeksQualified = entitlementWeeksQualified
            self.entitlementWeeksRemaining = entitlementWeeksRemaining
            self.overlapsWithOtherLeave = overlapsWithOtherLeave
            self.entitlementFailureReasons = entitlementFailureReasons
        }
    }
}

extension Xero.Payroll.UK.EmployeeStatutorySickLeave.EntitlementFailureReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UnableToCalculateAwe": .unableToCalculateAwe
            case "AweLowerThanLel": .aweLowerThanLel
            case "NotQualifiedInPreviousPiw": .notQualifiedInPreviousPiw
            case "ExceededMaximumEntitlementWeeksOfSsp": .exceededMaximumEntitlementWeeksOfSsp
            case "ExceededMaximumDurationOfPiw": .exceededMaximumDurationOfPiw
            case "SufficientNoticeNotGiven": .sufficientNoticeNotGiven
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unableToCalculateAwe: "UnableToCalculateAwe"
        case .aweLowerThanLel: "AweLowerThanLel"
        case .notQualifiedInPreviousPiw: "NotQualifiedInPreviousPiw"
        case .exceededMaximumEntitlementWeeksOfSsp: "ExceededMaximumEntitlementWeeksOfSsp"
        case .exceededMaximumDurationOfPiw: "ExceededMaximumDurationOfPiw"
        case .sufficientNoticeNotGiven: "SufficientNoticeNotGiven"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.EmployeeStatutorySickLeave {
    public enum EntitlementFailureReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unableToCalculateAwe
        case aweLowerThanLel
        case notQualifiedInPreviousPiw
        case exceededMaximumEntitlementWeeksOfSsp
        case exceededMaximumDurationOfPiw
        case sufficientNoticeNotGiven
        case other(String)
    }
}
