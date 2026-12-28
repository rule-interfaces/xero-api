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
public import Xero_Accounting_Types

extension XeroAccountingContracts2.Overpayments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Allocations: Allocations.Interface, Sendable {
        public protocol Interface {
            func create(
                overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroAccountingContracts2.Overpayments.Allocations.Request.CreateQuery,
                _ headers: XeroAccountingContracts2.Overpayments.Allocations.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.Overpayments.Allocations.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocations
            func delete(
                overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                allocationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Allocation
        }
    }
}

extension XeroAccountingContracts2.Overpayments.Allocations: HTTP.Interface {}

extension XeroAccountingContracts2.Overpayments.Allocations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/Overpayments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Allocations"
        HTTP.Query.form(XeroAccountingContracts2.Overpayments.Allocations.Request.CreateQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Overpayments.Allocations.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.Overpayments.Allocations.Request.Create.self)
    }
}

extension XeroAccountingContracts2.Overpayments.Allocations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api.xro/2.0/Overpayments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Allocations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.Overpayments.Allocations {
    public enum Request {}
}

extension XeroAccountingContracts2.Overpayments.Allocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("summarizeErrors")
        public var summarizeErrors: Bool?

        public init(summarizeErrors: Bool? = nil) {
            self.summarizeErrors = summarizeErrors
        }
    }
}

extension XeroAccountingContracts2.Overpayments.Allocations.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.Overpayments.Allocations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Allocations")
        public var allocations: [Xero.Accounting.Allocation]?

        public init(allocations: [Xero.Accounting.Allocation]? = nil) {
            self.allocations = allocations
        }
    }
}

extension XeroAccountingContracts2.Overpayments.Allocations.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Overpayments.Allocations.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
