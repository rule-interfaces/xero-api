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
public import Xero_Finance_Types

extension XeroFinanceContracts.API.FinancialStatements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrialBalance: TrialBalance.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroFinanceContracts.API.FinancialStatements.TrialBalance.Request.GetQuery) async throws(Xero.Finance.Failure) -> Xero.Finance.TrialBalanceResponse
        }
    }
}

extension XeroFinanceContracts.API.FinancialStatements.TrialBalance: HTTP.Interface {}

extension XeroFinanceContracts.API.FinancialStatements.TrialBalance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finance.xro/1.0/FinancialStatements/TrialBalance"
        HTTP.Query.form(XeroFinanceContracts.API.FinancialStatements.TrialBalance.Request.GetQuery.self)
    }
}

extension XeroFinanceContracts.API.FinancialStatements.TrialBalance {
    public enum Request {}
}

extension XeroFinanceContracts.API.FinancialStatements.TrialBalance.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("endDate")
        public var endDate: String?

        public init(endDate: String? = nil) {
            self.endDate = endDate
        }
    }
}
