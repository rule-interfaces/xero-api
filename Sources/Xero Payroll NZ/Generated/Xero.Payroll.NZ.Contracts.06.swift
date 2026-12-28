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
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API.Employees {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LeaveTypes: LeaveTypes.Interface, Sendable {
        public protocol Interface {
            func list(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveTypes
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveTypeObject
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "LeaveTypes"
    }
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "LeaveTypes"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("scheduleOfAccrual")
        public var scheduleOfAccrual: XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create.ScheduleOfAccrual?
        @Named("unitsAccruedAnnually")
        public var unitsAccruedAnnually: Double?
        @Named("typeOfUnitsToAccrue")
        public var typeOfUnitsToAccrue: String?
        @Named("maximumToAccrue")
        public var maximumToAccrue: Double?
        @Named("openingBalance")
        public var openingBalance: Double?
        @Named("openingBalanceTypeOfUnits")
        public var openingBalanceTypeOfUnits: String?
        @Named("rateAccruedHourly")
        public var rateAccruedHourly: Double?
        @Named("percentageOfGrossEarnings")
        public var percentageOfGrossEarnings: Double?
        @Named("includeHolidayPayEveryPay")
        public var includeHolidayPayEveryPay: Bool?
        @Named("showAnnualLeaveInAdvance")
        public var showAnnualLeaveInAdvance: Bool?
        @Named("annualLeaveTotalAmountPaid")
        public var annualLeaveTotalAmountPaid: Double?
        @Named("scheduleOfAccrualDate")
        public var scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scheduleOfAccrual: XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create.ScheduleOfAccrual? = nil,
            unitsAccruedAnnually: Double? = nil,
            typeOfUnitsToAccrue: String? = nil,
            maximumToAccrue: Double? = nil,
            openingBalance: Double? = nil,
            openingBalanceTypeOfUnits: String? = nil,
            rateAccruedHourly: Double? = nil,
            percentageOfGrossEarnings: Double? = nil,
            includeHolidayPayEveryPay: Bool? = nil,
            showAnnualLeaveInAdvance: Bool? = nil,
            annualLeaveTotalAmountPaid: Double? = nil,
            scheduleOfAccrualDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.leaveTypeId = leaveTypeId
            self.scheduleOfAccrual = scheduleOfAccrual
            self.unitsAccruedAnnually = unitsAccruedAnnually
            self.typeOfUnitsToAccrue = typeOfUnitsToAccrue
            self.maximumToAccrue = maximumToAccrue
            self.openingBalance = openingBalance
            self.openingBalanceTypeOfUnits = openingBalanceTypeOfUnits
            self.rateAccruedHourly = rateAccruedHourly
            self.percentageOfGrossEarnings = percentageOfGrossEarnings
            self.includeHolidayPayEveryPay = includeHolidayPayEveryPay
            self.showAnnualLeaveInAdvance = showAnnualLeaveInAdvance
            self.annualLeaveTotalAmountPaid = annualLeaveTotalAmountPaid
            self.scheduleOfAccrualDate = scheduleOfAccrualDate
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create.ScheduleOfAccrual {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AnnuallyAfter6Months": .annuallyAfter6Months
            case "OnAnniversaryDate": .onAnniversaryDate
            case "PercentageOfGrossEarnings": .percentageOfGrossEarnings
            case "NoAccruals": .noAccruals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .annuallyAfter6Months: "AnnuallyAfter6Months"
        case .onAnniversaryDate: "OnAnniversaryDate"
        case .percentageOfGrossEarnings: "PercentageOfGrossEarnings"
        case .noAccruals: "NoAccruals"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.LeaveTypes.Request.Create {
    public enum ScheduleOfAccrual: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case annuallyAfter6Months
        case onAnniversaryDate
        case percentageOfGrossEarnings
        case noAccruals
        case other(String)
    }
}
