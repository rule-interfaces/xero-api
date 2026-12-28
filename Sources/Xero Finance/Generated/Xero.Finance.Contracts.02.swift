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
    public struct BalanceSheet: BalanceSheet.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroFinanceContracts.API.FinancialStatements.BalanceSheet.Request.GetQuery) async throws(Xero.Finance.Failure) -> Xero.Finance.BalanceSheetResponse
        }
    }
}

extension XeroFinanceContracts.API.FinancialStatements.BalanceSheet: HTTP.Interface {}

extension XeroFinanceContracts.API.FinancialStatements.BalanceSheet.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finance.xro/1.0/FinancialStatements/BalanceSheet"
        HTTP.Query.form(XeroFinanceContracts.API.FinancialStatements.BalanceSheet.Request.GetQuery.self)
    }
}

extension XeroFinanceContracts.API.FinancialStatements.BalanceSheet {
    public enum Request {}
}

extension XeroFinanceContracts.API.FinancialStatements.BalanceSheet.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("balanceDate")
        public var balanceDate: String?

        public init(balanceDate: String? = nil) {
            self.balanceDate = balanceDate
        }
    }
}
