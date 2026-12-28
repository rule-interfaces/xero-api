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
    public struct BalanceSheet: BalanceSheet.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroAccountingContracts2.Reports.BalanceSheet.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows
        }
    }
}

extension XeroAccountingContracts2.Reports.BalanceSheet: HTTP.Interface {}

extension XeroAccountingContracts2.Reports.BalanceSheet.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Reports/BalanceSheet"
        HTTP.Query.form(XeroAccountingContracts2.Reports.BalanceSheet.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts2.Reports.BalanceSheet {
    public enum Request {}
}

extension XeroAccountingContracts2.Reports.BalanceSheet.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var periods: Int64?
        public var timeframe: XeroAccountingContracts2.Reports.BalanceSheet.Request.GetQuery.Timeframe?
        @Named("trackingOptionID1")
        public var trackingOptionId1: String?
        @Named("trackingOptionID2")
        public var trackingOptionId2: String?
        @Named("standardLayout")
        public var standardLayout: Bool?
        @Named("paymentsOnly")
        public var paymentsOnly: Bool?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            periods: Int64? = nil,
            timeframe: XeroAccountingContracts2.Reports.BalanceSheet.Request.GetQuery.Timeframe? = nil,
            trackingOptionId1: String? = nil,
            trackingOptionId2: String? = nil,
            standardLayout: Bool? = nil,
            paymentsOnly: Bool? = nil
        ) {
            self.date = date
            self.periods = periods
            self.timeframe = timeframe
            self.trackingOptionId1 = trackingOptionId1
            self.trackingOptionId2 = trackingOptionId2
            self.standardLayout = standardLayout
            self.paymentsOnly = paymentsOnly
        }
    }
}

extension XeroAccountingContracts2.Reports.BalanceSheet.Request.GetQuery.Timeframe {
    public var description: String { rawValue }
}

extension XeroAccountingContracts2.Reports.BalanceSheet.Request.GetQuery {
    public enum Timeframe: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case month = "MONTH"
        case quarter = "QUARTER"
        case year = "YEAR"
    }
}
