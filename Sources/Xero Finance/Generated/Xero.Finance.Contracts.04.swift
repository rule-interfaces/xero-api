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
    public struct ProfitAndLoss: ProfitAndLoss.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss.Request.GetQuery) async throws(Xero.Finance.Failure) -> Xero.Finance.ProfitAndLossResponse
        }
    }
}

extension XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss: HTTP.Interface {}

extension XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finance.xro/1.0/FinancialStatements/ProfitAndLoss"
        HTTP.Query.form(XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss.Request.GetQuery.self)
    }
}

extension XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss {
    public enum Request {}
}

extension XeroFinanceContracts.API.FinancialStatements.ProfitAndLoss.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?

        public init(startDate: String? = nil, endDate: String? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
