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
    public struct WorkingPatterns: WorkingPatterns.Interface, Sendable {
        public protocol Interface {
            func list(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeWorkingPatternsObject
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeWorkingPatternWithWorkingWeeksObject
            func get(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                employeeWorkingPatternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeWorkingPatternWithWorkingWeeksObject
            func delete(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                employeeWorkingPatternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeLeaveObject
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Working-Patterns"
    }
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Working-Patterns"
        HTTP.Header.record(XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Working-Patterns"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Working-Patterns"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("effectiveFrom")
        public var effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("workingWeeks")
        public var workingWeeks: [Xero.Payroll.NZ.WorkingWeek]

        public init(effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, workingWeeks: [Xero.Payroll.NZ.WorkingWeek]) {
            self.effectiveFrom = effectiveFrom
            self.workingWeeks = workingWeeks
        }
    }
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Employees.WorkingPatterns.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
