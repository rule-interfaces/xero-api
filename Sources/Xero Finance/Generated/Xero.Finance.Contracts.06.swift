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

extension XeroFinanceContracts.API.FinancialStatements.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revenue: Revenue.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue.Request.GetQuery) async throws(Xero.Finance.Failure) -> Xero.Finance.IncomeByContactResponse
        }
    }
}

extension XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue: HTTP.Interface {}

extension XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "finance.xro/1.0/FinancialStatements/contacts/revenue"
        HTTP.Query.form(XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue.Request.GetQuery.self)
    }
}

extension XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue {
    public enum Request {}
}

extension XeroFinanceContracts.API.FinancialStatements.Contacts.Revenue.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("contactIds")
        public var contactIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("includeManualJournals")
        public var includeManualJournals: Bool?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?

        public init(contactIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, includeManualJournals: Bool? = nil, startDate: String? = nil, endDate: String? = nil) {
            self.contactIds = contactIds
            self.includeManualJournals = includeManualJournals
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
