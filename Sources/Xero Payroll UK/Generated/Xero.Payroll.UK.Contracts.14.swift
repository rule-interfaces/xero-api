public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API.StatutoryLeaves {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sick: Sick.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutorySickLeaveObject
            func get(statutorySickLeaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutorySickLeaveObject
        }
    }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick: HTTP.Interface {}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/StatutoryLeaves/Sick"
        HTTP.Header.record(XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/StatutoryLeaves/Sick"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var entitlementFailureReasons: [XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create.EntitlementFailureReasons]?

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
            entitlementFailureReasons: [XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create.EntitlementFailureReasons]? = nil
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

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create.EntitlementFailureReasons {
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

extension XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create {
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
