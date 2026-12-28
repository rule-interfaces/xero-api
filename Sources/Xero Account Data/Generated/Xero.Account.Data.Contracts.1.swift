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
    public struct AccountBalances: AccountBalances.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroAccountDataContracts.API.AccountBalances.Request.ListQuery) async throws(Xero.Account.Data.Failure) -> Xero.Account.Data.AccountBalancesResponse
        }
    }
}

extension XeroAccountDataContracts.API.AccountBalances: HTTP.Interface {}

extension XeroAccountDataContracts.API.AccountBalances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "accountdata.xro/1.0/account-balances"
        HTTP.Query.form(XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.self)
    }
}

extension XeroAccountDataContracts.API.AccountBalances {
    public enum Request {}
}

extension XeroAccountDataContracts.API.AccountBalances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountingBasis")
        public var accountingBasis: XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.AccountingBasis
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("comparisonPeriodCount")
        public var comparisonPeriodCount: Int32?
        @Named("comparisonPeriodSize")
        public var comparisonPeriodSize: XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.ComparisonPeriodSize?
        @Named("accountIds")
        public var accountIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var `class`: [XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.Class]?
        public var type: [String]?
        @Named("systemAccountCodes")
        public var systemAccountCodes: [String]?
        @Named("trackingItemIds")
        public var trackingItemIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("unassignedToTrackingCategoryIds")
        public var unassignedToTrackingCategoryIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            accountingBasis: XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.AccountingBasis,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            comparisonPeriodCount: Int32? = nil,
            comparisonPeriodSize: XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.ComparisonPeriodSize? = nil,
            accountIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            class: [XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.Class]? = nil,
            type: [String]? = nil,
            systemAccountCodes: [String]? = nil,
            trackingItemIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            unassignedToTrackingCategoryIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.accountingBasis = accountingBasis
            self.date = date
            self.comparisonPeriodCount = comparisonPeriodCount
            self.comparisonPeriodSize = comparisonPeriodSize
            self.accountIds = accountIds
            self.`class` = `class`
            self.type = type
            self.systemAccountCodes = systemAccountCodes
            self.trackingItemIds = trackingItemIds
            self.unassignedToTrackingCategoryIds = unassignedToTrackingCategoryIds
        }
    }
}

extension XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.AccountingBasis {
    public var description: String { rawValue }
}

extension XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.ComparisonPeriodSize {
    public var description: String { rawValue }
}

extension XeroAccountDataContracts.API.AccountBalances.Request.ListQuery.Class {
    public var description: String { rawValue }
}

extension XeroAccountDataContracts.API.AccountBalances.Request.ListQuery {
    public enum AccountingBasis: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accrual = "ACCRUAL"
        case cash = "CASH"
    }
}

extension XeroAccountDataContracts.API.AccountBalances.Request.ListQuery {
    public enum ComparisonPeriodSize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day = "DAY"
        case week = "WEEK"
        case month = "MONTH"
        case quarter = "QUARTER"
        case year = "YEAR"
    }
}

extension XeroAccountDataContracts.API.AccountBalances.Request.ListQuery {
    public enum Class: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asset = "ASSET"
        case liability = "LIABILITY"
        case equity = "EQUITY"
        case revenue = "REVENUE"
        case expense = "EXPENSE"
    }
}
