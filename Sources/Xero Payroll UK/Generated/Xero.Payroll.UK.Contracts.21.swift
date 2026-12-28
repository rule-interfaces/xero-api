public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Payroll_UK_Types

extension XeroPayrollUKContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reimbursements: Reimbursements.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollUKContracts.API.Reimbursements.Request.ListQuery) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Reimbursements
            func create(
                _ headers: XeroPayrollUKContracts.API.Reimbursements.Request.CreateHeaders,
                _ request: XeroPayrollUKContracts.API.Reimbursements.Request.Create
            ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.ReimbursementObject
            func get(reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.ReimbursementObject
        }
    }
}

extension XeroPayrollUKContracts.API.Reimbursements: HTTP.Interface {}

extension XeroPayrollUKContracts.API.Reimbursements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Reimbursements"
        HTTP.Query.form(XeroPayrollUKContracts.API.Reimbursements.Request.ListQuery.self)
    }
}

extension XeroPayrollUKContracts.API.Reimbursements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Reimbursements"
        HTTP.Header.record(XeroPayrollUKContracts.API.Reimbursements.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollUKContracts.API.Reimbursements.Request.Create.self)
    }
}

extension XeroPayrollUKContracts.API.Reimbursements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/Reimbursements"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollUKContracts.API.Reimbursements {
    public enum Request {}
}

extension XeroPayrollUKContracts.API.Reimbursements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollUKContracts.API.Reimbursements.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollUKContracts.API.Reimbursements.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("accountID")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("reimbursementID")
        public var reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?

        public init(name: String, accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, currentRecord: Bool? = nil) {
            self.name = name
            self.accountId = accountId
            self.reimbursementId = reimbursementId
            self.currentRecord = currentRecord
        }
    }
}

extension XeroPayrollUKContracts.API.Reimbursements.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollUKContracts.API.Reimbursements.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
