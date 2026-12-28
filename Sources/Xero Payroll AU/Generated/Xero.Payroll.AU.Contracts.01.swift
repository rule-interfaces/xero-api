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
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Xero_Payroll_AU_Types

extension XeroPayrollAUContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Employees: Employees.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: XeroPayrollAUContracts.API.Employees.Request.ListQuery,
                _ headers: XeroPayrollAUContracts.API.Employees.Request.ListHeaders
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees
            func create(_ headers: XeroPayrollAUContracts.API.Employees.Request.CreateHeaders, _ request: [Xero.Payroll.AU.Employee]) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees
            func get(employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees
            func update(
                employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollAUContracts.API.Employees.Request.UpdateHeaders,
                _ request: [Xero.Payroll.AU.Employee]
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees
        }
    }
}

extension XeroPayrollAUContracts.API.Employees: HTTP.Interface {}

extension XeroPayrollAUContracts.API.Employees.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/1.0/Employees"
        HTTP.Query.form(XeroPayrollAUContracts.API.Employees.Request.ListQuery.self)
        HTTP.Header.record(XeroPayrollAUContracts.API.Employees.Request.ListHeaders.self)
    }
}

extension XeroPayrollAUContracts.API.Employees.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/1.0/Employees"
        HTTP.Header.record(XeroPayrollAUContracts.API.Employees.Request.CreateHeaders.self)
        HTTP.Body.json([Xero.Payroll.AU.Employee].self)
    }
}

extension XeroPayrollAUContracts.API.Employees.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/1.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollAUContracts.API.Employees.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/1.0/Employees"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollAUContracts.API.Employees.Request.UpdateHeaders.self)
        HTTP.Body.json([Xero.Payroll.AU.Employee].self)
    }
}

extension XeroPayrollAUContracts.API.Employees {
    public enum Request {}
}

extension XeroPayrollAUContracts.API.Employees.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        public var page: Int64?

        public init(where: String? = nil, order: String? = nil, page: Int64? = nil) {
            self.`where` = `where`
            self.order = order
            self.page = page
        }
    }
}

extension XeroPayrollAUContracts.API.Employees.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroPayrollAUContracts.API.Employees.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUContracts.API.Employees.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUContracts.API.Employees.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.Employees.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroPayrollAUContracts.API.Employees.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.Employees.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUContracts.API.Employees.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.Employees.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
