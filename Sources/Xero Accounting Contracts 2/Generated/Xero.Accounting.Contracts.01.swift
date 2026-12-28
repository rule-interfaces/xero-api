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
    public struct Journals: Journals.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: XeroAccountingContracts2.Journals.Request.ListQuery,
                _ headers: XeroAccountingContracts2.Journals.Request.ListHeaders
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Journals
            func get(journalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Journals
            func get(journalNumber: Int64) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Journals
        }
    }
}

extension XeroAccountingContracts2.Journals: HTTP.Interface {}

extension XeroAccountingContracts2.Journals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Journals"
        HTTP.Query.form(XeroAccountingContracts2.Journals.Request.ListQuery.self)
        HTTP.Header.record(XeroAccountingContracts2.Journals.Request.ListHeaders.self)
    }
}

extension XeroAccountingContracts2.Journals.GetJournalId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Journals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.Journals.GetJournalNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Journals"
        \.journalNumber
    }
}

extension XeroAccountingContracts2.Journals {
    public enum Request {}
}

extension XeroAccountingContracts2.Journals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        @Named("paymentsOnly")
        public var paymentsOnly: Bool?

        public init(offset: Int64? = nil, paymentsOnly: Bool? = nil) {
            self.offset = offset
            self.paymentsOnly = paymentsOnly
        }
    }
}

extension XeroAccountingContracts2.Journals.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}

extension XeroAccountingContracts2.Journals.Request.ListHeaders {
    public static var names: [String] { ["If-Modified-Since"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifModifiedSince: values.ifModifiedSince)
    }

    public var values: Values { .init(ifModifiedSince: ifModifiedSince) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.Journals.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Modified-Since")
        public var ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.ifModifiedSince = ifModifiedSince
        }
    }
}
