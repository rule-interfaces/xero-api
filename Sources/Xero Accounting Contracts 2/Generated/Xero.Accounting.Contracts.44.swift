public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Accounting_Types

extension XeroAccountingContracts2.TrackingCategories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func create(
                trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.TrackingCategories.Options.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.TrackingCategories.Options.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingOptions
            func update(
                trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.TrackingCategories.Options.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.TrackingCategories.Options.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingOptions
            func delete(
                trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingOptions
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options: HTTP.Interface {}

extension XeroAccountingContracts2.TrackingCategories.Options.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/TrackingCategories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Options"
        HTTP.Header.record(XeroAccountingContracts2.TrackingCategories.Options.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.TrackingCategories.Options.Request.Create.self)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/TrackingCategories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Options"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.TrackingCategories.Options.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.TrackingCategories.Options.Request.Update.self)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api.xro/2.0/TrackingCategories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Options"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options {
    public enum Request {}
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("TrackingOptionID")
        public var trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("Status")
        public var status: XeroAccountingContracts2.TrackingCategories.Options.Request.Create.Status?
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            status: XeroAccountingContracts2.TrackingCategories.Options.Request.Create.Status? = nil,
            trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.trackingOptionId = trackingOptionId
            self.name = name
            self.status = status
            self.trackingCategoryId = trackingCategoryId
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("TrackingOptionID")
        public var trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("Status")
        public var status: XeroAccountingContracts2.TrackingCategories.Options.Request.Update.Status?
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            status: XeroAccountingContracts2.TrackingCategories.Options.Request.Update.Status? = nil,
            trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.trackingOptionId = trackingOptionId
            self.name = name
            self.status = status
            self.trackingCategoryId = trackingCategoryId
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ARCHIVED": .archived
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .archived: "ARCHIVED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ARCHIVED": .archived
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .archived: "ARCHIVED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Options.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}
