public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Xero_Payroll_AU_Types

extension XeroPayrollAUContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayItems: PayItems.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XeroPayrollAUContracts.API.PayItems.Request.GetQuery,
                _ headers: XeroPayrollAUContracts.API.PayItems.Request.GetHeaders
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayItems
            func create(
                _ headers: XeroPayrollAUContracts.API.PayItems.Request.CreateHeaders,
                _ request: XeroPayrollAUContracts.API.PayItems.Request.Create
            ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayItems
        }
    }
}

extension XeroPayrollAUContracts.API.PayItems: HTTP.Interface {}

extension XeroPayrollAUContracts.API.PayItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/1.0/PayItems"
        HTTP.Query.form(XeroPayrollAUContracts.API.PayItems.Request.GetQuery.self)
        HTTP.Header.record(XeroPayrollAUContracts.API.PayItems.Request.GetHeaders.self)
    }
}

extension XeroPayrollAUContracts.API.PayItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/1.0/PayItems"
        HTTP.Header.record(XeroPayrollAUContracts.API.PayItems.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollAUContracts.API.PayItems.Request.Create.self)
    }
}

extension XeroPayrollAUContracts.API.PayItems {
    public enum Request {}
}

extension XeroPayrollAUContracts.API.PayItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension XeroPayrollAUContracts.API.PayItems.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroPayrollAUContracts.API.PayItems.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUContracts.API.PayItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("EarningsRates")
        public var earningsRates: [Xero.Payroll.AU.EarningsRate]?
        @Named("DeductionTypes")
        public var deductionTypes: [Xero.Payroll.AU.DeductionType]?
        @Named("LeaveTypes")
        public var leaveTypes: [Xero.Payroll.AU.LeaveType]?
        @Named("ReimbursementTypes")
        public var reimbursementTypes: [Xero.Payroll.AU.ReimbursementType]?

        public init(
            earningsRates: [Xero.Payroll.AU.EarningsRate]? = nil,
            deductionTypes: [Xero.Payroll.AU.DeductionType]? = nil,
            leaveTypes: [Xero.Payroll.AU.LeaveType]? = nil,
            reimbursementTypes: [Xero.Payroll.AU.ReimbursementType]? = nil
        ) {
            self.earningsRates = earningsRates
            self.deductionTypes = deductionTypes
            self.leaveTypes = leaveTypes
            self.reimbursementTypes = reimbursementTypes
        }
    }
}

extension XeroPayrollAUContracts.API.PayItems.Request.GetHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.PayItems.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroPayrollAUContracts.API.PayItems.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUContracts.API.PayItems.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
