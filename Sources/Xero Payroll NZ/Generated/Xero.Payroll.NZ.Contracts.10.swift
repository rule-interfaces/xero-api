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
    public struct SalaryAndWages: SalaryAndWages.Interface, Sendable {
        public protocol Interface {
            func list(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.ListQuery
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWages
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject
            func get(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWages
            func update(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.UpdateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject
            func delete(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "SalaryAndWages"
        HTTP.Query.form(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "SalaryAndWages"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "SalaryAndWages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "SalaryAndWages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "SalaryAndWages"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("numberOfUnitsPerWeek")
        public var numberOfUnitsPerWeek: Double
        @Named("numberOfUnitsPerDay")
        public var numberOfUnitsPerDay: Double
        @Named("effectiveFrom")
        public var effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("annualSalary")
        public var annualSalary: Double
        public var status: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.Status
        @Named("paymentType")
        public var paymentType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.PaymentType
        @Named("salaryAndWagesID")
        public var salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("daysPerWeek")
        public var daysPerWeek: Double?
        @Named("workPatternType")
        public var workPatternType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.WorkPatternType?

        public init(
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            numberOfUnitsPerWeek: Double,
            numberOfUnitsPerDay: Double,
            effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            annualSalary: Double,
            status: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.Status,
            paymentType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.PaymentType,
            salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ratePerUnit: Double? = nil,
            daysPerWeek: Double? = nil,
            workPatternType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.WorkPatternType? = nil
        ) {
            self.earningsRateId = earningsRateId
            self.numberOfUnitsPerWeek = numberOfUnitsPerWeek
            self.numberOfUnitsPerDay = numberOfUnitsPerDay
            self.effectiveFrom = effectiveFrom
            self.annualSalary = annualSalary
            self.status = status
            self.paymentType = paymentType
            self.salaryAndWagesId = salaryAndWagesId
            self.ratePerUnit = ratePerUnit
            self.daysPerWeek = daysPerWeek
            self.workPatternType = workPatternType
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("numberOfUnitsPerWeek")
        public var numberOfUnitsPerWeek: Double
        @Named("numberOfUnitsPerDay")
        public var numberOfUnitsPerDay: Double
        @Named("effectiveFrom")
        public var effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("annualSalary")
        public var annualSalary: Double
        public var status: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.Status
        @Named("paymentType")
        public var paymentType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.PaymentType
        @Named("salaryAndWagesID")
        public var salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("ratePerUnit")
        public var ratePerUnit: Double?
        @Named("daysPerWeek")
        public var daysPerWeek: Double?
        @Named("workPatternType")
        public var workPatternType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.WorkPatternType?

        public init(
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            numberOfUnitsPerWeek: Double,
            numberOfUnitsPerDay: Double,
            effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            annualSalary: Double,
            status: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.Status,
            paymentType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.PaymentType,
            salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ratePerUnit: Double? = nil,
            daysPerWeek: Double? = nil,
            workPatternType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.WorkPatternType? = nil
        ) {
            self.earningsRateId = earningsRateId
            self.numberOfUnitsPerWeek = numberOfUnitsPerWeek
            self.numberOfUnitsPerDay = numberOfUnitsPerDay
            self.effectiveFrom = effectiveFrom
            self.annualSalary = annualSalary
            self.status = status
            self.paymentType = paymentType
            self.salaryAndWagesId = salaryAndWagesId
            self.ratePerUnit = ratePerUnit
            self.daysPerWeek = daysPerWeek
            self.workPatternType = workPatternType
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Pending": .pending
            case "History": .history
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .pending: "Pending"
        case .history: "History"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Salary": .salary
            case "Hourly": .hourly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .salary: "Salary"
        case .hourly: "Hourly"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.WorkPatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DaysAndHours": .daysAndHours
            case "RegularWeek": .regularWeek
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daysAndHours: "DaysAndHours"
        case .regularWeek: "RegularWeek"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case history
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case salary
        case hourly
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create {
    public enum WorkPatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daysAndHours
        case regularWeek
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Pending": .pending
            case "History": .history
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .pending: "Pending"
        case .history: "History"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Salary": .salary
            case "Hourly": .hourly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .salary: "Salary"
        case .hourly: "Hourly"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.WorkPatternType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DaysAndHours": .daysAndHours
            case "RegularWeek": .regularWeek
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daysAndHours: "DaysAndHours"
        case .regularWeek: "RegularWeek"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case history
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case salary
        case hourly
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update {
    public enum WorkPatternType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daysAndHours
        case regularWeek
        case other(String)
    }
}
