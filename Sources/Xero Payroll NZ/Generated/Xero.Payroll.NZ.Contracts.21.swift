public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Payroll_NZ_Types

extension XeroPayrollNZContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayRunCalendars: PayRunCalendars.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.PayRunCalendars.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunCalendars
            func create(
                _ headers: XeroPayrollNZContracts.API.PayRunCalendars.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.PayRunCalendars.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunCalendarObject
            func get(payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunCalendarObject
        }
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars: HTTP.Interface {}

extension XeroPayrollNZContracts.API.PayRunCalendars.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/PayRunCalendars"
        HTTP.Query.form(XeroPayrollNZContracts.API.PayRunCalendars.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/PayRunCalendars"
        HTTP.Header.record(XeroPayrollNZContracts.API.PayRunCalendars.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.PayRunCalendars.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/PayRunCalendars"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?

        public init(page: Int64? = nil) {
            self.page = page
        }
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("calendarType")
        public var calendarType: XeroPayrollNZContracts.API.PayRunCalendars.Request.Create.CalendarType
        @Named("periodStartDate")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("paymentDate")
        public var paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("periodEndDate")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("updatedDateUTC")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            calendarType: XeroPayrollNZContracts.API.PayRunCalendars.Request.Create.CalendarType,
            periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.calendarType = calendarType
            self.periodStartDate = periodStartDate
            self.paymentDate = paymentDate
            self.payrollCalendarId = payrollCalendarId
            self.periodEndDate = periodEndDate
            self.updatedDateUtc = updatedDateUtc
        }
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Request.Create.CalendarType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Weekly": .weekly
            case "Fortnightly": .fortnightly
            case "FourWeekly": .fourWeekly
            case "Monthly": .monthly
            case "Annual": .annual
            case "Quarterly": .quarterly
            case "TwiceMonthly": .twiceMonthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "Weekly"
        case .fortnightly: "Fortnightly"
        case .fourWeekly: "FourWeekly"
        case .monthly: "Monthly"
        case .annual: "Annual"
        case .quarterly: "Quarterly"
        case .twiceMonthly: "TwiceMonthly"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.PayRunCalendars.Request.Create {
    public enum CalendarType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case fortnightly
        case fourWeekly
        case monthly
        case annual
        case quarterly
        case twiceMonthly
        case other(String)
    }
}
