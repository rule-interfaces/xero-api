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
public import Xero_Payroll_AU_V2_Types

extension XeroPayrollAUV2Contracts.API.Timesheets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lines: Lines.Interface, Sendable {
        public protocol Interface {
            func create(
                timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.CreateHeaders,
                _ request: XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.Create
            ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLineObject
            func update(
                timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.UpdateHeaders,
                _ request: XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.Update
            ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLineObject
            func delete(
                timesheetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Payroll.AU.V2.Failure) -> Xero.Payroll.AU.V2.TimesheetLine
        }
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines: HTTP.Interface {}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "payroll.xro/2.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Lines"
        HTTP.Header.record(XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.CreateHeaders.self)
        HTTP.Body.json(XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.Create.self)
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "payroll.xro/2.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Lines"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.Update.self)
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "payroll.xro/2.0/Timesheets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Lines"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines {
    public enum Request {}
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("numberOfUnits")
        public var numberOfUnits: Double
        @Named("timesheetLineID")
        public var timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("trackingItemID")
        public var trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            numberOfUnits: Double,
            timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.earningsRateId = earningsRateId
            self.numberOfUnits = numberOfUnits
            self.timesheetLineId = timesheetLineId
            self.trackingItemId = trackingItemId
        }
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("earningsRateID")
        public var earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("numberOfUnits")
        public var numberOfUnits: Double
        @Named("timesheetLineID")
        public var timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("trackingItemID")
        public var trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            numberOfUnits: Double,
            timesheetLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackingItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.date = date
            self.earningsRateId = earningsRateId
            self.numberOfUnits = numberOfUnits
            self.timesheetLineId = timesheetLineId
            self.trackingItemId = trackingItemId
        }
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroPayrollAUV2Contracts.API.Timesheets.Lines.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
