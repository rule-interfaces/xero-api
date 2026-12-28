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
public import Xero_App_Store_Types

extension XeroAppStoreContracts.API.Subscriptions.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageRecords: UsageRecords.Interface, Sendable {
        public protocol Interface {
            func create(
                subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                subscriptionItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.CreateHeaders,
                _ request: XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.Create
            ) async throws(Xero.App.Store.Failure) -> Xero.App.Store.UsageRecord
            func replace(
                subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                subscriptionItemId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                usageRecordId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.ReplaceHeaders,
                _ request: XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.Replace
            ) async throws(Xero.App.Store.Failure) -> Xero.App.Store.UsageRecord
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords: HTTP.Interface {}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "appstore/2.0/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "items"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "usage-records"
        HTTP.Header.record(XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.Create.self)
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "appstore/2.0/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "items"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "usage-records"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.ReplaceHeaders.self)
        HTTP.Body.json(XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.Replace.self)
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords {
    public enum Request {}
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var quantity: Int32
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(quantity: Int32, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.quantity = quantity
            self.timestamp = timestamp
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var quantity: Int32

        public init(quantity: Int32) {
            self.quantity = quantity
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.ReplaceHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAppStoreContracts.API.Subscriptions.Items.UsageRecords.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
