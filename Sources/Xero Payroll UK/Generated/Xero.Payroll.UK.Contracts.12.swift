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

extension XeroPayrollUKContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Employees: Employees.Interface, Sendable {
        public protocol Interface {
            var tax: XeroPayrollUKContracts.API.Employees.Tax { get }
            var ukopeningbalances: XeroPayrollUKContracts.API.Employees.Ukopeningbalances { get }
            var leave: XeroPayrollUKContracts.API.Employees.Leave { get }
            var leaveBalances: XeroPayrollUKContracts.API.Employees.LeaveBalances { get }
            var statutoryLeaveBalance: XeroPayrollUKContracts.API.Employees.StatutoryLeaveBalance { get }
            var leavePeriods: XeroPayrollUKContracts.API.Employees.LeavePeriods { get }
            var leaveTypes: XeroPayrollUKContracts.API.Employees.LeaveTypes { get }
            var paymentMethods: XeroPayrollUKContracts.API.Employees.PaymentMethods { get }
            var payTemplates: XeroPayrollUKContracts.API.Employees.PayTemplates { get }
            var salaryAndWages: XeroPayrollUKContracts.API.Employees.SalaryAndWages { get }
            func list(_ query: XeroPayrollUKContracts.API.Employees.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Employees
            func create(
                _ headers: XeroPayrollUKContracts.API.Employees.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeObject
            func get(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeObject
            func update(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.Request.UpdateHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.Request.Update
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeObject
            func employment(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.Request.EmploymentHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.Request.Employment
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmploymentObject
            func paytemplateearnings(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.Request.PaytemplateearningsHeaders,
                _ request: [Xero.Payroll.UK.EarningsTemplate]
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeePayTemplates
        }
    }
}

extension XeroPayrollUKContracts.API.Employees: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Employees.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Query.form(XeroPayrollUKContracts.API.Employees.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.Request.Update.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Employment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Employment"
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.Request.EmploymentHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.Request.Employment.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Paytemplateearnings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "paytemplateearnings"
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.Request.PaytemplateearningsHeaders.self)
        HTTP.Body.json([Xero.Payroll.UK.EarningsTemplate].self)
    }
}

extension XeroPayrollUKContracts.API.Employees {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Employees.Request {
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

extension XeroPayrollUKContracts.API.Employees.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var address: Xero.Payroll.UK.Address
        public var gender: XeroPayrollUKContracts.API.Employees.Request.Create.Gender
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var email: String?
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
        @Named("niCategory")
        public var niCategory: XeroPayrollUKContracts.API.Employees.Request.Create.NiCategory?
        @Named("niCategories")
        public var niCategories: [Xero.Payroll.UK.NICategory]?
        @Named("nationalInsuranceNumber")
        public var nationalInsuranceNumber: String?
        @Named("isOffPayrollWorker")
        public var isOffPayrollWorker: Bool?
        public var contracts: [Xero.Payroll.UK.Contracts]?

        public init(
            title: String,
            firstName: String,
            lastName: String,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            address: Xero.Payroll.UK.Address,
            gender: XeroPayrollUKContracts.API.Employees.Request.Create.Gender,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            email: String? = nil,
            phoneNumber: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            niCategory: XeroPayrollUKContracts.API.Employees.Request.Create.NiCategory? = nil,
            niCategories: [Xero.Payroll.UK.NICategory]? = nil,
            nationalInsuranceNumber: String? = nil,
            isOffPayrollWorker: Bool? = nil,
            contracts: [Xero.Payroll.UK.Contracts]? = nil
        ) {
            self.title = title
            self.firstName = firstName
            self.lastName = lastName
            self.dateOfBirth = dateOfBirth
            self.address = address
            self.gender = gender
            self.employeeId = employeeId
            self.email = email
            self.phoneNumber = phoneNumber
            self.startDate = startDate
            self.endDate = endDate
            self.payrollCalendarId = payrollCalendarId
            self.updatedDateUtc = updatedDateUtc
            self.createdDateUtc = createdDateUtc
            self.niCategory = niCategory
            self.niCategories = niCategories
            self.nationalInsuranceNumber = nationalInsuranceNumber
            self.isOffPayrollWorker = isOffPayrollWorker
            self.contracts = contracts
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String
        @Named("firstName")
        public var firstName: String
        @Named("lastName")
        public var lastName: String
        @Named("dateOfBirth")
        public var dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var address: Xero.Payroll.UK.Address
        public var gender: XeroPayrollUKContracts.API.Employees.Request.Update.Gender
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var email: String?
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
        @Named("niCategory")
        public var niCategory: XeroPayrollUKContracts.API.Employees.Request.Update.NiCategory?
        @Named("niCategories")
        public var niCategories: [Xero.Payroll.UK.NICategory]?
        @Named("nationalInsuranceNumber")
        public var nationalInsuranceNumber: String?
        @Named("isOffPayrollWorker")
        public var isOffPayrollWorker: Bool?
        public var contracts: [Xero.Payroll.UK.Contracts]?

        public init(
            title: String,
            firstName: String,
            lastName: String,
            dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            address: Xero.Payroll.UK.Address,
            gender: XeroPayrollUKContracts.API.Employees.Request.Update.Gender,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            email: String? = nil,
            phoneNumber: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            niCategory: XeroPayrollUKContracts.API.Employees.Request.Update.NiCategory? = nil,
            niCategories: [Xero.Payroll.UK.NICategory]? = nil,
            nationalInsuranceNumber: String? = nil,
            isOffPayrollWorker: Bool? = nil,
            contracts: [Xero.Payroll.UK.Contracts]? = nil
        ) {
            self.title = title
            self.firstName = firstName
            self.lastName = lastName
            self.dateOfBirth = dateOfBirth
            self.address = address
            self.gender = gender
            self.employeeId = employeeId
            self.email = email
            self.phoneNumber = phoneNumber
            self.startDate = startDate
            self.endDate = endDate
            self.payrollCalendarId = payrollCalendarId
            self.updatedDateUtc = updatedDateUtc
            self.createdDateUtc = createdDateUtc
            self.niCategory = niCategory
            self.niCategories = niCategories
            self.nationalInsuranceNumber = nationalInsuranceNumber
            self.isOffPayrollWorker = isOffPayrollWorker
            self.contracts = contracts
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request {
    public struct EmploymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Employment: Hashable, Sendable, JSON.Coded {
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("employeeNumber")
        public var employeeNumber: String
        @Named("niCategories")
        public var niCategories: [Xero.Payroll.UK.NICategory]
        @Named("niCategory")
        public var niCategory: XeroPayrollUKContracts.API.Employees.Request.Employment.NiCategory?
        public var contracts: [Xero.Payroll.UK.Contracts]?

        public init(
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            employeeNumber: String,
            niCategories: [Xero.Payroll.UK.NICategory],
            niCategory: XeroPayrollUKContracts.API.Employees.Request.Employment.NiCategory? = nil,
            contracts: [Xero.Payroll.UK.Contracts]? = nil
        ) {
            self.payrollCalendarId = payrollCalendarId
            self.startDate = startDate
            self.employeeNumber = employeeNumber
            self.niCategories = niCategories
            self.niCategory = niCategory
            self.contracts = contracts
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request {
    public struct PaytemplateearningsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.Create.Gender {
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

extension XeroPayrollUKContracts.API.Employees.Request.Create.NiCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "B": .b
            case "C": .c
            case "F": .f
            case "H": .h
            case "I": .i
            case "J": .j
            case "L": .l
            case "M": .m
            case "S": .s
            case "V": .v
            case "X": .x
            case "Z": .z
            case "D": .d
            case "E": .e
            case "K": .k
            case "N": .n
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .b: "B"
        case .c: "C"
        case .f: "F"
        case .h: "H"
        case .i: "I"
        case .j: "J"
        case .l: "L"
        case .m: "M"
        case .s: "S"
        case .v: "V"
        case .x: "X"
        case .z: "Z"
        case .d: "D"
        case .e: "E"
        case .k: "K"
        case .n: "N"
        case .other(let value): value
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.Create {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case m
        case f
        case other(String)
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.Create {
    public enum NiCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case f
        case h
        case i
        case j
        case l
        case m
        case s
        case v
        case x
        case z
        case d
        case e
        case k
        case n
        case other(String)
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.Update.Gender {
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

extension XeroPayrollUKContracts.API.Employees.Request.Update.NiCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "B": .b
            case "C": .c
            case "F": .f
            case "H": .h
            case "I": .i
            case "J": .j
            case "L": .l
            case "M": .m
            case "S": .s
            case "V": .v
            case "X": .x
            case "Z": .z
            case "D": .d
            case "E": .e
            case "K": .k
            case "N": .n
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .b: "B"
        case .c: "C"
        case .f: "F"
        case .h: "H"
        case .i: "I"
        case .j: "J"
        case .l: "L"
        case .m: "M"
        case .s: "S"
        case .v: "V"
        case .x: "X"
        case .z: "Z"
        case .d: "D"
        case .e: "E"
        case .k: "K"
        case .n: "N"
        case .other(let value): value
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.Update {
    public enum Gender: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case m
        case f
        case other(String)
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.Update {
    public enum NiCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case f
        case h
        case i
        case j
        case l
        case m
        case s
        case v
        case x
        case z
        case d
        case e
        case k
        case n
        case other(String)
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.EmploymentHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.Request.EmploymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.Employment.NiCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "A": .a
            case "B": .b
            case "C": .c
            case "F": .f
            case "H": .h
            case "I": .i
            case "J": .j
            case "L": .l
            case "M": .m
            case "S": .s
            case "V": .v
            case "X": .x
            case "Z": .z
            case "D": .d
            case "E": .e
            case "K": .k
            case "N": .n
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .a: "A"
        case .b: "B"
        case .c: "C"
        case .f: "F"
        case .h: "H"
        case .i: "I"
        case .j: "J"
        case .l: "L"
        case .m: "M"
        case .s: "S"
        case .v: "V"
        case .x: "X"
        case .z: "Z"
        case .d: "D"
        case .e: "E"
        case .k: "K"
        case .n: "N"
        case .other(let value): value
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.Employment {
    public enum NiCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case a
        case b
        case c
        case f
        case h
        case i
        case j
        case l
        case m
        case s
        case v
        case x
        case z
        case d
        case e
        case k
        case n
        case other(String)
    }
}

extension XeroPayrollUKContracts.API.Employees.Request.PaytemplateearningsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.Request.PaytemplateearningsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
