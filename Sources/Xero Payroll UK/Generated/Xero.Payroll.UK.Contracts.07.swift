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

extension XeroPayrollUKContracts.API.Employees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LeaveTypes: LeaveTypes.Interface, Sendable {
        public protocol Interface {
            func list(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveTypes
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveTypeObject
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "LeaveTypes"
    }
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "LeaveTypes"
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("scheduleOfAccrual")
        public var scheduleOfAccrual: XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.Create.ScheduleOfAccrual
        @Named("hoursAccruedAnnually")
        public var hoursAccruedAnnually: Double?
        @Named("maximumToAccrue")
        public var maximumToAccrue: Double?
        @Named("openingBalance")
        public var openingBalance: Double?
        @Named("rateAccruedHourly")
        public var rateAccruedHourly: Double?
        @Named("scheduleOfAccrualDate")
        public var scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            scheduleOfAccrual: XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.Create.ScheduleOfAccrual,
            hoursAccruedAnnually: Double? = nil,
            maximumToAccrue: Double? = nil,
            openingBalance: Double? = nil,
            rateAccruedHourly: Double? = nil,
            scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.leaveTypeId = leaveTypeId
            self.scheduleOfAccrual = scheduleOfAccrual
            self.hoursAccruedAnnually = hoursAccruedAnnually
            self.maximumToAccrue = maximumToAccrue
            self.openingBalance = openingBalance
            self.rateAccruedHourly = rateAccruedHourly
            self.scheduleOfAccrualDate = scheduleOfAccrualDate
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.Create.ScheduleOfAccrual {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BeginningOfCalendarYear": .beginningOfCalendarYear
            case "OnAnniversaryDate": .onAnniversaryDate
            case "EachPayPeriod": .eachPayPeriod
            case "OnHourWorked": .onHourWorked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beginningOfCalendarYear: "BeginningOfCalendarYear"
        case .onAnniversaryDate: "OnAnniversaryDate"
        case .eachPayPeriod: "EachPayPeriod"
        case .onHourWorked: "OnHourWorked"
        case .other(let value): value
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.LeaveTypes.Request.Create {
    public enum ScheduleOfAccrual: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beginningOfCalendarYear
        case onAnniversaryDate
        case eachPayPeriod
        case onHourWorked
        case other(String)
    }
}
