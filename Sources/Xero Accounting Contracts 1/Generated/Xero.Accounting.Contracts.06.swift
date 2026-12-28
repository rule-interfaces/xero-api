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

extension XeroAccountingContracts1.BankTransactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            func list(bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords
            func create(
                bankTransactionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts1.BankTransactions.History.Request.CreateHeaders,
                _ request: XeroAccountingContracts1.BankTransactions.History.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.HistoryRecords
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.History: HTTP.Interface {}

extension XeroAccountingContracts1.BankTransactions.History.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "History"
    }
}

extension XeroAccountingContracts1.BankTransactions.History.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/BankTransactions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "History"
        HTTP.Header.record(XeroAccountingContracts1.BankTransactions.History.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts1.BankTransactions.History.Request.Create.self)
    }
}

extension XeroAccountingContracts1.BankTransactions.History {
    public enum Request {}
}

extension XeroAccountingContracts1.BankTransactions.History.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.History.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("HistoryRecords")
        public var historyRecords: [Xero.Accounting.HistoryRecord]?

        public init(historyRecords: [Xero.Accounting.HistoryRecord]? = nil) {
            self.historyRecords = historyRecords
        }
    }
}

extension XeroAccountingContracts1.BankTransactions.History.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts1.BankTransactions.History.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
