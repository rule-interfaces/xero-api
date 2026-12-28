import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Accounting_Types

extension XeroAccountingContracts2.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TenNinetyNine: TenNinetyNine.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroAccountingContracts2.Reports.TenNinetyNine.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.Reports
        }
    }
}

extension XeroAccountingContracts2.Reports.TenNinetyNine: HTTP.Interface {}

extension XeroAccountingContracts2.Reports.TenNinetyNine.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Reports/TenNinetyNine"
        HTTP.Query.form(XeroAccountingContracts2.Reports.TenNinetyNine.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts2.Reports.TenNinetyNine {
    public enum Request {}
}

extension XeroAccountingContracts2.Reports.TenNinetyNine.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("reportYear")
        public var reportYear: String?

        public init(reportYear: String? = nil) {
            self.reportYear = reportYear
        }
    }
}
