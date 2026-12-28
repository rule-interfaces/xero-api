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
    public struct ProfitAndLoss: ProfitAndLoss.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroAccountingContracts2.Reports.ProfitAndLoss.Request.GetQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.ReportWithRows
        }
    }
}

extension XeroAccountingContracts2.Reports.ProfitAndLoss: HTTP.Interface {}

extension XeroAccountingContracts2.Reports.ProfitAndLoss.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Reports/ProfitAndLoss"
        HTTP.Query.form(XeroAccountingContracts2.Reports.ProfitAndLoss.Request.GetQuery.self)
    }
}

extension XeroAccountingContracts2.Reports.ProfitAndLoss {
    public enum Request {}
}

extension XeroAccountingContracts2.Reports.ProfitAndLoss.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("fromDate")
        public var fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("toDate")
        public var toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var periods: Int64?
        public var timeframe: XeroAccountingContracts2.Reports.ProfitAndLoss.Request.GetQuery.Timeframe?
        @Named("trackingCategoryID")
        public var trackingCategoryId: String?
        @Named("trackingCategoryID2")
        public var trackingCategoryId2: String?
        @Named("trackingOptionID")
        public var trackingOptionId: String?
        @Named("trackingOptionID2")
        public var trackingOptionId2: String?
        @Named("standardLayout")
        public var standardLayout: Bool?
        @Named("paymentsOnly")
        public var paymentsOnly: Bool?

        public init(
            fromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            toDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            periods: Int64? = nil,
            timeframe: XeroAccountingContracts2.Reports.ProfitAndLoss.Request.GetQuery.Timeframe? = nil,
            trackingCategoryId: String? = nil,
            trackingCategoryId2: String? = nil,
            trackingOptionId: String? = nil,
            trackingOptionId2: String? = nil,
            standardLayout: Bool? = nil,
            paymentsOnly: Bool? = nil
        ) {
            self.fromDate = fromDate
            self.toDate = toDate
            self.periods = periods
            self.timeframe = timeframe
            self.trackingCategoryId = trackingCategoryId
            self.trackingCategoryId2 = trackingCategoryId2
            self.trackingOptionId = trackingOptionId
            self.trackingOptionId2 = trackingOptionId2
            self.standardLayout = standardLayout
            self.paymentsOnly = paymentsOnly
        }
    }
}

extension XeroAccountingContracts2.Reports.ProfitAndLoss.Request.GetQuery.Timeframe {
    public var description: String { rawValue }
}

extension XeroAccountingContracts2.Reports.ProfitAndLoss.Request.GetQuery {
    public enum Timeframe: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case month = "MONTH"
        case quarter = "QUARTER"
        case year = "YEAR"
    }
}
