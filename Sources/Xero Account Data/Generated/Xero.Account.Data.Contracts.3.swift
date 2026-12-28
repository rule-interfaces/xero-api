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
public import Xero_Account_Data_Types

extension XeroAccountDataContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountTransactions: AccountTransactions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery) async throws(Xero.Account.Data.Failure) -> Xero.Account.Data.AccountTransactionsResponse
        }
    }
}

extension XeroAccountDataContracts.API.AccountTransactions: HTTP.Interface {}

extension XeroAccountDataContracts.API.AccountTransactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "accountdata.xro/1.0/account-transactions"
        HTTP.Query.form(XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.self).minimum(1, "accountIds") { $0.accountIds?.count }
    }
}

extension XeroAccountDataContracts.API.AccountTransactions {
    public enum Request {}
}

extension XeroAccountDataContracts.API.AccountTransactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountingBasis")
        public var accountingBasis: XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.AccountingBasis?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("accountIds")
        public var accountIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var `class`: [XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.Class]?
        public var type: [String]?
        @Named("systemAccountCodes")
        public var systemAccountCodes: [String]?
        public var include: [String]?
        @Named("maxJournalNumber")
        public var maxJournalNumber: Int64?
        public var token: String?

        public init(
            accountingBasis: XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.AccountingBasis? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            accountIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            class: [XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.Class]? = nil,
            type: [String]? = nil,
            systemAccountCodes: [String]? = nil,
            include: [String]? = nil,
            maxJournalNumber: Int64? = nil,
            token: String? = nil
        ) {
            self.accountingBasis = accountingBasis
            self.startDate = startDate
            self.endDate = endDate
            self.accountIds = accountIds
            self.`class` = `class`
            self.type = type
            self.systemAccountCodes = systemAccountCodes
            self.include = include
            self.maxJournalNumber = maxJournalNumber
            self.token = token
        }
    }
}

extension XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.AccountingBasis {
    public var description: String { rawValue }
}

extension XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery.Class {
    public var description: String { rawValue }
}

extension XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery {
    public enum AccountingBasis: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accrual = "ACCRUAL"
        case cash = "CASH"
    }
}

extension XeroAccountDataContracts.API.AccountTransactions.Request.ListQuery {
    public enum Class: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asset = "ASSET"
        case liability = "LIABILITY"
        case equity = "EQUITY"
        case revenue = "REVENUE"
        case expense = "EXPENSE"
    }
}
