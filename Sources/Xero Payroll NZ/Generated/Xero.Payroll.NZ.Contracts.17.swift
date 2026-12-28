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
    public struct LeaveTypes: LeaveTypes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.LeaveTypes.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeaveTypes
            func create(
                _ headers: XeroPayrollNZContracts.API.LeaveTypes.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.LeaveTypes.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeaveTypeObject
            func get(leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.LeaveTypeObject
        }
    }
}

extension XeroPayrollNZContracts.API.LeaveTypes: HTTP.Interface {}

extension XeroPayrollNZContracts.API.LeaveTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/LeaveTypes"
        HTTP.Query.form(XeroPayrollNZContracts.API.LeaveTypes.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.LeaveTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/LeaveTypes"
        HTTP.Header.record(XeroPayrollNZContracts.API.LeaveTypes.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.LeaveTypes.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.LeaveTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/LeaveTypes"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.LeaveTypes {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.LeaveTypes.Request {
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

extension XeroPayrollNZContracts.API.LeaveTypes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.LeaveTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("isPaidLeave")
        public var isPaidLeave: Bool
        @Named("showOnPayslip")
        public var showOnPayslip: Bool
        @Named("leaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("isActive")
        public var isActive: Bool?
        @Named("typeOfUnits")
        public var typeOfUnits: String?
        @Named("typeOfUnitsToAccrue")
        public var typeOfUnitsToAccrue: String?

        public init(
            name: String,
            isPaidLeave: Bool,
            showOnPayslip: Bool,
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isActive: Bool? = nil,
            typeOfUnits: String? = nil,
            typeOfUnitsToAccrue: String? = nil
        ) {
            self.name = name
            self.isPaidLeave = isPaidLeave
            self.showOnPayslip = showOnPayslip
            self.leaveTypeId = leaveTypeId
            self.updatedDateUtc = updatedDateUtc
            self.isActive = isActive
            self.typeOfUnits = typeOfUnits
            self.typeOfUnitsToAccrue = typeOfUnitsToAccrue
        }
    }
}

extension XeroPayrollNZContracts.API.LeaveTypes.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.LeaveTypes.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
