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
public import Xero_Accounting_Types

extension XeroAccountingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Overpayments: Overpayments.Interface, Sendable {
        public protocol Interface {
            var allocations: XeroAccountingContracts2.Overpayments.Allocations { get }
            var history: XeroAccountingContracts2.Overpayments.History { get }
            func list(
                _ query: XeroAccountingContracts2.Overpayments.Request.ListQuery,
                _ headers: XeroAccountingContracts2.Overpayments.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Overpayments
            func get(overpaymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Overpayments
        }
    }
}

extension XeroAccountingContracts2.Overpayments: HTTP.Interface {}

extension XeroAccountingContracts2.Overpayments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Overpayments"
        HTTP.Query.form(XeroAccountingContracts2.Overpayments.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Overpayments.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts2.Overpayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Overpayments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.Overpayments {
    public enum Request {}
}

extension XeroAccountingContracts2.Overpayments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        public var page: Int64?
        public var unitdp: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("References")
        public var references: Xero.Accounting.Joined<String>?

        public init(where: String? = nil, order: String? = nil, page: Int64? = nil, unitdp: Int64? = nil, pageSize: Int64? = nil, references: Xero.Accounting.Joined<String>? = nil) {
            self.`where` = `where`
            self.order = order
            self.page = page
            self.unitdp = unitdp
            self.pageSize = pageSize
            self.references = references
        }
    }
}

extension XeroAccountingContracts2.Overpayments.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.Overpayments.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Overpayments.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}
