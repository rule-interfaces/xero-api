public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Xero_Accounting_Types

extension XeroAccountingContracts2.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrialBalance: TrialBalance.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroAccountingContracts2.Reports.TrialBalance.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows
        }
    }
}

extension XeroAccountingContracts2.Reports.TrialBalance: HTTP.Interface {}

extension XeroAccountingContracts2.Reports.TrialBalance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Reports/TrialBalance"
        HTTP.Query.form(XeroAccountingContracts2.Reports.TrialBalance.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts2.Reports.TrialBalance {
    public enum Request {}
}

extension XeroAccountingContracts2.Reports.TrialBalance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("paymentsOnly")
        public var paymentsOnly: Bool?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, paymentsOnly: Bool? = nil) {
            self.date = date
            self.paymentsOnly = paymentsOnly
        }
    }
}
