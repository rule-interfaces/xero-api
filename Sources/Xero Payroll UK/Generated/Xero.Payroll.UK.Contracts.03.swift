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
    public struct Leave: Leave.Interface, Sendable {
        public protocol Interface {
            func list(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaves
            func create(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.Leave.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.Leave.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject
            func get(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject
            func update(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollUKContracts.API.Employees.Leave.Request.UpdateHeaders,
                _ request: XeroPayrollUKContracts.API.Employees.Leave.Request.Update
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject
            func delete(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeLeaveObject
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Employees.Leave.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Leave"
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Leave"
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.Leave.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.Leave.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Leave"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Leave"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollUKContracts.API.Employees.Leave.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Employees.Leave.Request.Update.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "payroll.xro/2.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Leave"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Employees.Leave.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("leaveID")
        public var leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var periods: [Xero.Payroll.UK.LeavePeriod]?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            description: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            periods: [Xero.Payroll.UK.LeavePeriod]? = nil,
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

extension XeroPayrollUKContracts.API.Employees.Leave.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("leaveID")
        public var leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var periods: [Xero.Payroll.UK.LeavePeriod]?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            description: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            periods: [Xero.Payroll.UK.LeavePeriod]? = nil,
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

extension XeroPayrollUKContracts.API.Employees.Leave.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Employees.Leave.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
