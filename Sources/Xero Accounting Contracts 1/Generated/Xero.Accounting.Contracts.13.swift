public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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

extension XeroAccountingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Budgets: Budgets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroAccountingContracts1.Budgets.Request.ListQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Budgets
            func get(budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: XeroAccountingContracts1.Budgets.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Budgets
        }
    }
}

extension XeroAccountingContracts1.Budgets: HTTP.Interface {}

extension XeroAccountingContracts1.Budgets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Budgets"
        HTTP.Query.form(XeroAccountingContracts1.Budgets.Request.ListQuery.self)
    }
}

extension XeroAccountingContracts1.Budgets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Budgets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroAccountingContracts1.Budgets.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts1.Budgets {
    public enum Request {}
}

extension XeroAccountingContracts1.Budgets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("IDs")
        public var ids: String?
        @Named("DateTo")
        public var dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateFrom")
        public var dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(ids: String? = nil, dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.ids = ids
            self.dateTo = dateTo
            self.dateFrom = dateFrom
        }
    }
}

extension XeroAccountingContracts1.Budgets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("DateTo")
        public var dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateFrom")
        public var dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(dateTo: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.dateTo = dateTo
            self.dateFrom = dateFrom
        }
    }
}
