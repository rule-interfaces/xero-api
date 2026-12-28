public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Xero_Finance_Types

extension XeroFinanceContracts.API.BankStatementsPlus {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statements: Statements.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroFinanceContracts.API.BankStatementsPlus.Statements.Request.ListQuery) async throws(Xero.Finance.Failure) -> Xero.Finance.BankStatementAccountingResponse
        }
    }
}

extension XeroFinanceContracts.API.BankStatementsPlus.Statements: HTTP.Interface {}

extension XeroFinanceContracts.API.BankStatementsPlus.Statements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finance.xro/1.0/BankStatementsPlus/statements"
        HTTP.Query.form(XeroFinanceContracts.API.BankStatementsPlus.Statements.Request.ListQuery.self)
    }
}

extension XeroFinanceContracts.API.BankStatementsPlus.Statements {
    public enum Request {}
}

extension XeroFinanceContracts.API.BankStatementsPlus.Statements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("BankAccountID")
        public var bankAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("FromDate")
        public var fromDate: String
        @Named("ToDate")
        public var toDate: String
        @Named("SummaryOnly")
        public var summaryOnly: Bool?

        public init(bankAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, fromDate: String, toDate: String, summaryOnly: Bool? = nil) {
            self.bankAccountId = bankAccountId
            self.fromDate = fromDate
            self.toDate = toDate
            self.summaryOnly = summaryOnly
        }
    }
}
