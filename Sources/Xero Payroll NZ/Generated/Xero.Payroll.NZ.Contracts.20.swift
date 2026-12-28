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
    public struct Timesheets: Timesheets.Interface, Sendable {
        public protocol Interface {
            var lines: XeroPayrollNZContracts.API.Timesheets.Lines { get }
            func list(_ query: XeroPayrollNZContracts.API.Timesheets.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Timesheets
            func create(
                _ headers: XeroPayrollNZContracts.API.Timesheets.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.Timesheets.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject
            func get(timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject
            func delete(timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetLine
            func approve(
                timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Timesheets.Request.ApproveHeaders
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject
            func revertToDraft(
                timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollNZContracts.API.Timesheets.Request.RevertToDraftHeaders
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.TimesheetObject
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets: HTTP.Interface {}

extension XeroPayrollNZContracts.API.Timesheets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Timesheets"
        HTTP.Query.form(XeroPayrollNZContracts.API.Timesheets.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Timesheets"
        HTTP.Header.record(XeroPayrollNZContracts.API.Timesheets.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.Timesheets.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "payroll.xro/2.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Approve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Approve"
        HTTP.Header.record(XeroPayrollNZContracts.API.Timesheets.Request.ApproveHeaders.self)
    }
}

extension XeroPayrollNZContracts.API.Timesheets.RevertToDraft: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "RevertToDraft"
        HTTP.Header.record(XeroPayrollNZContracts.API.Timesheets.Request.RevertToDraftHeaders.self)
    }
}

extension XeroPayrollNZContracts.API.Timesheets {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.Timesheets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var filter: String?
        public var status: String?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var sort: String?

        public init(page: Int64? = nil, filter: String? = nil, status: String? = nil, startDate: String? = nil, endDate: String? = nil, sort: String? = nil) {
            self.page = page
            self.filter = filter
            self.status = status
            self.startDate = startDate
            self.endDate = endDate
            self.sort = sort
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("employeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("timesheetID")
        public var timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: XeroPayrollNZContracts.API.Timesheets.Request.Create.Status?
        @Named("totalHours")
        public var totalHours: Double?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timesheetLines")
        public var timesheetLines: [Xero.Payroll.NZ.TimesheetLine]?

        public init(
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            status: XeroPayrollNZContracts.API.Timesheets.Request.Create.Status? = nil,
            totalHours: Double? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timesheetLines: [Xero.Payroll.NZ.TimesheetLine]? = nil
        ) {
            self.payrollCalendarId = payrollCalendarId
            self.employeeId = employeeId
            self.startDate = startDate
            self.endDate = endDate
            self.timesheetId = timesheetId
            self.status = status
            self.totalHours = totalHours
            self.updatedDateUtc = updatedDateUtc
            self.timesheetLines = timesheetLines
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request {
    public struct ApproveHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request {
    public struct RevertToDraftHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Timesheets.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Draft": .draft
            case "Approved": .approved
            case "Completed": .completed
            case "Requested": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "Draft"
        case .approved: "Approved"
        case .completed: "Completed"
        case .requested: "Requested"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case approved
        case completed
        case requested
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request.ApproveHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Timesheets.Request.ApproveHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.Timesheets.Request.RevertToDraftHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.Timesheets.Request.RevertToDraftHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
