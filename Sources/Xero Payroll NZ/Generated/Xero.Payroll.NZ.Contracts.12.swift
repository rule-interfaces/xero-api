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

extension XeroPayrollNZContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Employees: Employees.Interface, Sendable {
        public protocol Interface {
            var tax: XeroPayrollNZContracts.API.Employees.Tax { get }
            var openingBalances: XeroPayrollNZContracts.API.Employees.OpeningBalances { get }
            var leave: XeroPayrollNZContracts.API.Employees.Leave { get }
            var leaveBalances: XeroPayrollNZContracts.API.Employees.LeaveBalances { get }
            var leavePeriods: XeroPayrollNZContracts.API.Employees.LeavePeriods { get }
            var leaveTypes: XeroPayrollNZContracts.API.Employees.LeaveTypes { get }
            var paymentMethods: XeroPayrollNZContracts.API.Employees.PaymentMethods { get }
            var payTemplates: XeroPayrollNZContracts.API.Employees.PayTemplates { get }
            var salaryAndWages: XeroPayrollNZContracts.API.Employees.SalaryAndWages { get }
            var workingPatterns: XeroPayrollNZContracts.API.Employees.WorkingPatterns { get }
            func list(_ query: XeroPayrollNZContracts.API.Employees.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Employees
            func create(
                _ headers: XeroPayrollNZContracts.API.Employees.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeObject
            func get(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeObject
            func update(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.Request.UpdateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.Request.Update
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeObject
            func employment(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.Request.EmploymentHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.Request.Employment
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmploymentObject
            func leaveSetup(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.Request.LeaveSetupHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.Request.LeaveSetup
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveSetupObject
            func payTemplateEarnings(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.Request.PayTemplateEarningsHeaders,
                _ request: [Xero.Payroll.NZ.EarningsTemplate]
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeEarningsTemplates
        }
    }
}

extension XeroPayrollNZContracts.API.Employees: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Employees.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Query.form(XeroPayrollNZContracts.API.Employees.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.Request.Update.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.Employment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Employment"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.Request.EmploymentHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.Request.Employment.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.LeaveSetup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "LeaveSetup"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.Request.LeaveSetupHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.Request.LeaveSetup.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.PayTemplateEarnings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "PayTemplateEarnings"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.Request.PayTemplateEarningsHeaders.self)
        HTTP.Body.json([Xero.Payroll.NZ.EarningsTemplate].self)
    }
}

extension XeroPayrollNZContracts.API.Employees {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Employees.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        public var page: Int64?

        public init(filter: String? = nil, page: Int64? = nil) {
            self.filter = filter
            self.page = page
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var address: Xero.Payroll.NZ.Address
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var title: String?
        public var email: String?
        public var gender: XeroPayrollNZContracts.API.Employees.Request.Create.Gender?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdDateUTC")
        public var createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("jobTitle")
        public var jobTitle: String?
        @Named("engagementType")
        public var engagementType: String?
        @Named("fixedTermEndDate")
        public var fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            firstName: String,
            lastName: String,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            address: Xero.Payroll.NZ.Address,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            title: String? = nil,
            email: String? = nil,
            gender: XeroPayrollNZContracts.API.Employees.Request.Create.Gender? = nil,
            phoneNumber: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            jobTitle: String? = nil,
            engagementType: String? = nil,
            fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.dateOfBirth = dateOfBirth
            self.address = address
            self.employeeId = employeeId
            self.title = title
            self.email = email
            self.gender = gender
            self.phoneNumber = phoneNumber
            self.startDate = startDate
            self.endDate = endDate
            self.payrollCalendarId = payrollCalendarId
            self.updatedDateUtc = updatedDateUtc
            self.createdDateUtc = createdDateUtc
            self.jobTitle = jobTitle
            self.engagementType = engagementType
            self.fixedTermEndDate = fixedTermEndDate
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var address: Xero.Payroll.NZ.Address
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var title: String?
        public var email: String?
        public var gender: XeroPayrollNZContracts.API.Employees.Request.Update.Gender?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdDateUTC")
        public var createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("jobTitle")
        public var jobTitle: String?
        @Named("engagementType")
        public var engagementType: String?
        @Named("fixedTermEndDate")
        public var fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            firstName: String,
            lastName: String,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            address: Xero.Payroll.NZ.Address,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            title: String? = nil,
            email: String? = nil,
            gender: XeroPayrollNZContracts.API.Employees.Request.Update.Gender? = nil,
            phoneNumber: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            jobTitle: String? = nil,
            engagementType: String? = nil,
            fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.dateOfBirth = dateOfBirth
            self.address = address
            self.employeeId = employeeId
            self.title = title
            self.email = email
            self.gender = gender
            self.phoneNumber = phoneNumber
            self.startDate = startDate
            self.endDate = endDate
            self.payrollCalendarId = payrollCalendarId
            self.updatedDateUtc = updatedDateUtc
            self.createdDateUtc = createdDateUtc
            self.jobTitle = jobTitle
            self.engagementType = engagementType
            self.fixedTermEndDate = fixedTermEndDate
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    public struct EmploymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employment: Hashable, Sendable, JSON.Coded {
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("engagementType")
        public var engagementType: String
        @Named("payRunCalendarID")
        public var payRunCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("fixedTermEndDate")
        public var fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            engagementType: String,
            payRunCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            fixedTermEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.payrollCalendarId = payrollCalendarId
            self.startDate = startDate
            self.engagementType = engagementType
            self.payRunCalendarId = payRunCalendarId
            self.fixedTermEndDate = fixedTermEndDate
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    public struct LeaveSetupHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveSetup: Hashable, Sendable, JSON.Coded {
        @Named("includeHolidayPay")
        public var includeHolidayPay: Bool?
        @Named("holidayPayOpeningBalance")
        public var holidayPayOpeningBalance: Double?
        @Named("annualLeaveOpeningBalance")
        public var annualLeaveOpeningBalance: Double?
        @Named("negativeAnnualLeaveBalancePaidAmount")
        public var negativeAnnualLeaveBalancePaidAmount: Double?
        @Named("SickLeaveToAccrueAnnually")
        public var sickLeaveToAccrueAnnually: Double?
        @Named("SickLeaveMaximumToAccrue")
        public var sickLeaveMaximumToAccrue: Double?
        @Named("sickLeaveOpeningBalance")
        public var sickLeaveOpeningBalance: Double?
        @Named("SickLeaveScheduleOfAccrual")
        public var sickLeaveScheduleOfAccrual: String?
        @Named("SickLeaveAnniversaryDate")
        public var sickLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("AnnualLeaveAnniversaryDate")
        public var annualLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            includeHolidayPay: Bool? = nil,
            holidayPayOpeningBalance: Double? = nil,
            annualLeaveOpeningBalance: Double? = nil,
            negativeAnnualLeaveBalancePaidAmount: Double? = nil,
            sickLeaveToAccrueAnnually: Double? = nil,
            sickLeaveMaximumToAccrue: Double? = nil,
            sickLeaveOpeningBalance: Double? = nil,
            sickLeaveScheduleOfAccrual: String? = nil,
            sickLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            annualLeaveAnniversaryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.includeHolidayPay = includeHolidayPay
            self.holidayPayOpeningBalance = holidayPayOpeningBalance
            self.annualLeaveOpeningBalance = annualLeaveOpeningBalance
            self.negativeAnnualLeaveBalancePaidAmount = negativeAnnualLeaveBalancePaidAmount
            self.sickLeaveToAccrueAnnually = sickLeaveToAccrueAnnually
            self.sickLeaveMaximumToAccrue = sickLeaveMaximumToAccrue
            self.sickLeaveOpeningBalance = sickLeaveOpeningBalance
            self.sickLeaveScheduleOfAccrual = sickLeaveScheduleOfAccrual
            self.sickLeaveAnniversaryDate = sickLeaveAnniversaryDate
            self.annualLeaveAnniversaryDate = annualLeaveAnniversaryDate
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request {
    public struct PayTemplateEarningsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.Create.Gender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "M": .m
            case "F": .f
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .m: "M"
        case .f: "F"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.Create {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case m
        case f
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.Update.Gender {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "M": .m
            case "F": .f
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .m: "M"
        case .f: "F"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.Update {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case m
        case f
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.EmploymentHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.Request.EmploymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.LeaveSetupHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.Request.LeaveSetupHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.Request.PayTemplateEarningsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.Request.PayTemplateEarningsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
