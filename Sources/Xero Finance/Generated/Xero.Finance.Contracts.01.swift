import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Xero_Finance_Types

extension XeroFinanceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CashValidation: CashValidation.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroFinanceContracts.API.CashValidation.Request.ListQuery) async throws(Xero.Finance.Failure) -> [Xero.Finance.CashValidationResponse]
        }
    }
}

extension XeroFinanceContracts.API.CashValidation: HTTP.Interface {}

extension XeroFinanceContracts.API.CashValidation.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finance.xro/1.0/CashValidation"
        HTTP.Query.form(XeroFinanceContracts.API.CashValidation.Request.ListQuery.self)
    }
}

extension XeroFinanceContracts.API.CashValidation {
    public enum Request {}
}

extension XeroFinanceContracts.API.CashValidation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("balanceDate")
        public var balanceDate: String?
        @Named("asAtSystemDate")
        public var asAtSystemDate: String?
        @Named("beginDate")
        public var beginDate: String?

        public init(balanceDate: String? = nil, asAtSystemDate: String? = nil, beginDate: String? = nil) {
            self.balanceDate = balanceDate
            self.asAtSystemDate = asAtSystemDate
            self.beginDate = beginDate
        }
    }
}
