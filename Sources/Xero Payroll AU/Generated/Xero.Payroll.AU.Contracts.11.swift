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
    public struct Timesheets: Timesheets.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: XeroPayrollAUContracts.API.Timesheets.Request.ListQuery,
                _ headers: XeroPayrollAUContracts.API.Timesheets.Request.ListHeaders
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Timesheets
            func create(
                _ headers: XeroPayrollAUContracts.API.Timesheets.Request.CreateHeaders,
                _ request: [Xero.Payroll.AU.Timesheet]
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Timesheets
            func get(timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.TimesheetObject
            func update(
                timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollAUContracts.API.Timesheets.Request.UpdateHeaders,
                _ request: [Xero.Payroll.AU.Timesheet]
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Timesheets
        }
    }
}

extension XeroPayrollAUContracts.API.Timesheets: HTTP.Interface {}

extension XeroPayrollAUContracts.API.Timesheets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/1.0/Timesheets"
        HTTP.Query.form(XeroPayrollAUContracts.API.Timesheets.Request.ListQuery.self)
        HTTP.Header.record(XeroPayrollAUContracts.API.Timesheets.Request.ListHeaders.self)
    }
}

extension XeroPayrollAUContracts.API.Timesheets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/1.0/Timesheets"
        HTTP.Header.record(XeroPayrollAUContracts.API.Timesheets.Request.CreateHeaders.self)
        HTTP.Body.json([Xero.Payroll.AU.Timesheet].self)
    }
}

extension XeroPayrollAUContracts.API.Timesheets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/1.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollAUContracts.API.Timesheets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/1.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollAUContracts.API.Timesheets.Request.UpdateHeaders.self)
        HTTP.Body.json([Xero.Payroll.AU.Timesheet].self)
    }
}

extension XeroPayrollAUContracts.API.Timesheets {
    public enum Request {}
}

extension XeroPayrollAUContracts.API.Timesheets.Request {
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

extension XeroPayrollAUContracts.API.Timesheets.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroPayrollAUContracts.API.Timesheets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUContracts.API.Timesheets.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUContracts.API.Timesheets.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.Timesheets.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroPayrollAUContracts.API.Timesheets.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.Timesheets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUContracts.API.Timesheets.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.Timesheets.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
