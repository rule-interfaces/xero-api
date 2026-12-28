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
    public struct LeaveTypes: LeaveTypes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollUKContracts.API.LeaveTypes.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.LeaveTypes
            func create(
                _ headers: XeroPayrollUKContracts.API.LeaveTypes.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.LeaveTypes.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.LeaveTypeObject
            func get(leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.LeaveTypeObject
        }
    }
}

extension XeroPayrollUKContracts.API.LeaveTypes: HTTP.Interface {}

extension XeroPayrollUKContracts.API.LeaveTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/LeaveTypes"
        HTTP.Query.form(XeroPayrollUKContracts.API.LeaveTypes.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.LeaveTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/LeaveTypes"
        HTTP.Header.record(XeroPayrollUKContracts.API.LeaveTypes.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.LeaveTypes.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.LeaveTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/LeaveTypes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.LeaveTypes {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.LeaveTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("ActiveOnly")
        public var activeOnly: Bool?

        public init(page: Int64? = nil, activeOnly: Bool? = nil) {
            self.page = page
            self.activeOnly = activeOnly
        }
    }
}

extension XeroPayrollUKContracts.API.LeaveTypes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.LeaveTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("isPaidLeave")
        public var isPaidLeave: Bool
        @Named("showOnPayslip")
        public var showOnPayslip: Bool
        @Named("leaveID")
        public var leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("isActive")
        public var isActive: Bool?
        @Named("isStatutoryLeave")
        public var isStatutoryLeave: Bool?

        public init(
            name: String,
            isPaidLeave: Bool,
            showOnPayslip: Bool,
            leaveId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isActive: Bool? = nil,
            isStatutoryLeave: Bool? = nil
        ) {
            self.name = name
            self.isPaidLeave = isPaidLeave
            self.showOnPayslip = showOnPayslip
            self.leaveId = leaveId
            self.leaveTypeId = leaveTypeId
            self.updatedDateUtc = updatedDateUtc
            self.isActive = isActive
            self.isStatutoryLeave = isStatutoryLeave
        }
    }
}

extension XeroPayrollUKContracts.API.LeaveTypes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.LeaveTypes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
