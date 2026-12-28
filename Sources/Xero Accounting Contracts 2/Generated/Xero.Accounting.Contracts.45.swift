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

extension XeroAccountingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrackingCategories: TrackingCategories.Interface, Sendable {
        public protocol Interface {
            var options: XeroAccountingContracts2.TrackingCategories.Options { get }
            func list(_ query: XeroAccountingContracts2.TrackingCategories.Request.ListQuery) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories
            func create(
                _ headers: XeroAccountingContracts2.TrackingCategories.Request.CreateHeaders,
                _ request: XeroAccountingContracts2.TrackingCategories.Request.Create
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories
            func get(trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories
            func update(
                trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroAccountingContracts2.TrackingCategories.Request.UpdateHeaders,
                _ request: XeroAccountingContracts2.TrackingCategories.Request.Update
            ) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories
            func delete(trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Accounting.Failure) -> Xero.Accounting.TrackingCategories
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories: HTTP.Interface {}

extension XeroAccountingContracts2.TrackingCategories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/TrackingCategories"
        HTTP.Query.form(XeroAccountingContracts2.TrackingCategories.Request.ListQuery.self)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api.xro/2.0/TrackingCategories"
        HTTP.Header.record(XeroAccountingContracts2.TrackingCategories.Request.CreateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.TrackingCategories.Request.Create.self)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/TrackingCategories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api.xro/2.0/TrackingCategories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroAccountingContracts2.TrackingCategories.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroAccountingContracts2.TrackingCategories.Request.Update.self)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api.xro/2.0/TrackingCategories"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroAccountingContracts2.TrackingCategories {
    public enum Request {}
}

extension XeroAccountingContracts2.TrackingCategories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `where`: String?
        public var order: String?
        @Named("includeArchived")
        public var includeArchived: Bool?

        public init(where: String? = nil, order: String? = nil, includeArchived: Bool? = nil) {
            self.`where` = `where`
            self.order = order
            self.includeArchived = includeArchived
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TrackingOptionID")
        public var trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("Option")
        public var option: String?
        @Named("Status")
        public var status: XeroAccountingContracts2.TrackingCategories.Request.Create.Status?
        @Named("Options")
        public var options: [Xero.Accounting.TrackingOption]?

        public init(
            trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            option: String? = nil,
            status: XeroAccountingContracts2.TrackingCategories.Request.Create.Status? = nil,
            options: [Xero.Accounting.TrackingOption]? = nil
        ) {
            self.trackingCategoryId = trackingCategoryId
            self.trackingOptionId = trackingOptionId
            self.name = name
            self.option = option
            self.status = status
            self.options = options
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TrackingOptionID")
        public var trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("Option")
        public var option: String?
        @Named("Status")
        public var status: XeroAccountingContracts2.TrackingCategories.Request.Update.Status?
        @Named("Options")
        public var options: [Xero.Accounting.TrackingOption]?

        public init(
            trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            option: String? = nil,
            status: XeroAccountingContracts2.TrackingCategories.Request.Update.Status? = nil,
            options: [Xero.Accounting.TrackingOption]? = nil
        ) {
            self.trackingCategoryId = trackingCategoryId
            self.trackingOptionId = trackingOptionId
            self.name = name
            self.option = option
            self.status = status
            self.options = options
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.TrackingCategories.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Request.Create.Status {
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

extension XeroAccountingContracts2.TrackingCategories.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension XeroAccountingContracts2.TrackingCategories.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroAccountingContracts2.TrackingCategories.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroAccountingContracts2.TrackingCategories.Request.Update.Status {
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

extension XeroAccountingContracts2.TrackingCategories.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}
