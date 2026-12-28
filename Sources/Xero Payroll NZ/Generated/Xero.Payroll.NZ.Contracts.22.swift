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
    public struct PayRuns: PayRuns.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroPayrollNZContracts.API.PayRuns.Request.ListQuery) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRuns
            func create(
                _ headers: XeroPayrollNZContracts.API.PayRuns.Request.CreateHeaders,
                _ request: XeroPayrollNZContracts.API.PayRuns.Request.Create
            ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunObject
            func get(payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunObject
        }
    }
}

extension XeroPayrollNZContracts.API.PayRuns: HTTP.Interface {}

extension XeroPayrollNZContracts.API.PayRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/PayRuns"
        HTTP.Query.form(XeroPayrollNZContracts.API.PayRuns.Request.ListQuery.self)
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/PayRuns"
        HTTP.Header.record(XeroPayrollNZContracts.API.PayRuns.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollNZContracts.API.PayRuns.Request.Create.self)
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "payroll.xro/2.0/PayRuns"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollNZContracts.API.PayRuns {
    public enum Request {}
}

extension XeroPayrollNZContracts.API.PayRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var status: XeroPayrollNZContracts.API.PayRuns.Request.ListQuery.Status?

        public init(page: Int64? = nil, status: XeroPayrollNZContracts.API.PayRuns.Request.ListQuery.Status? = nil) {
            self.page = page
            self.status = status
        }
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("payRunID")
        public var payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("payrollCalendarID")
        public var payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("periodStartDate")
        public var periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("periodEndDate")
        public var periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("paymentDate")
        public var paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("totalCost")
        public var totalCost: Double?
        @Named("totalPay")
        public var totalPay: Double?
        @Named("payRunStatus")
        public var payRunStatus: XeroPayrollNZContracts.API.PayRuns.Request.Create.PayRunStatus?
        @Named("payRunType")
        public var payRunType: XeroPayrollNZContracts.API.PayRuns.Request.Create.PayRunType?
        @Named("calendarType")
        public var calendarType: XeroPayrollNZContracts.API.PayRuns.Request.Create.CalendarType?
        @Named("postedDateTime")
        public var postedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("paySlips")
        public var paySlips: [Xero.Payroll.NZ.PaySlip]?

        public init(
            payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            payrollCalendarId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            periodStartDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            periodEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            paymentDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            totalCost: Double? = nil,
            totalPay: Double? = nil,
            payRunStatus: XeroPayrollNZContracts.API.PayRuns.Request.Create.PayRunStatus? = nil,
            payRunType: XeroPayrollNZContracts.API.PayRuns.Request.Create.PayRunType? = nil,
            calendarType: XeroPayrollNZContracts.API.PayRuns.Request.Create.CalendarType? = nil,
            postedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            paySlips: [Xero.Payroll.NZ.PaySlip]? = nil
        ) {
            self.payRunId = payRunId
            self.payrollCalendarId = payrollCalendarId
            self.periodStartDate = periodStartDate
            self.periodEndDate = periodEndDate
            self.paymentDate = paymentDate
            self.totalCost = totalCost
            self.totalPay = totalPay
            self.payRunStatus = payRunStatus
            self.payRunType = payRunType
            self.calendarType = calendarType
            self.postedDateTime = postedDateTime
            self.paySlips = paySlips
        }
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft = "Draft"
        case posted = "Posted"
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.Create.PayRunStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Draft": .draft
            case "Posted": .posted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "Draft"
        case .posted: "Posted"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.Create.PayRunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Scheduled": .scheduled
            case "Unscheduled": .unscheduled
            case "EarlierYearUpdate": .earlierYearUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "Scheduled"
        case .unscheduled: "Unscheduled"
        case .earlierYearUpdate: "EarlierYearUpdate"
        case .other(let value): value
        }
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.Create.CalendarType {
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

extension XeroPayrollNZContracts.API.PayRuns.Request.Create {
    public enum PayRunStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case posted
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.Create {
    public enum PayRunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case unscheduled
        case earlierYearUpdate
        case other(String)
    }
}

extension XeroPayrollNZContracts.API.PayRuns.Request.Create {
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
