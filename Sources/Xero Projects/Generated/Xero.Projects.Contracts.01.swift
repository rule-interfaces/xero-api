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
public import Xero_Projects_Types

extension XeroProjectsContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroProjectsContracts.API.Projects.Tasks.Request.ListQuery
            ) async throws(Xero.Projects.Failure) -> Xero.Projects.Tasks
            func create(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroProjectsContracts.API.Projects.Tasks.Request.CreateHeaders,
                _ request: XeroProjectsContracts.API.Projects.Tasks.Request.Create
            ) async throws(Xero.Projects.Failure) -> Xero.Projects.Task
            func get(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Projects.Failure) -> Xero.Projects.Task
            func update(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroProjectsContracts.API.Projects.Tasks.Request.UpdateHeaders,
                _ request: XeroProjectsContracts.API.Projects.Tasks.Request.Update
            ) async throws(Xero.Projects.Failure)
            func delete(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Projects.Failure)
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks: HTTP.Interface {}

extension XeroProjectsContracts.API.Projects.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Tasks"
        HTTP.Query.form(XeroProjectsContracts.API.Projects.Tasks.Request.ListQuery.self)
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Tasks"
        HTTP.Header.record(XeroProjectsContracts.API.Projects.Tasks.Request.CreateHeaders.self)
        HTTP.Body.json(XeroProjectsContracts.API.Projects.Tasks.Request.Create.self)
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Tasks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Tasks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroProjectsContracts.API.Projects.Tasks.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroProjectsContracts.API.Projects.Tasks.Request.Update.self)
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Tasks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroProjectsContracts.API.Projects.Tasks {
    public enum Request {}
}

extension XeroProjectsContracts.API.Projects.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("taskIds")
        public var taskIds: String?
        @Named("chargeType")
        public var chargeType: XeroProjectsContracts.API.Projects.Tasks.Request.ListQuery.ChargeType?

        public init(page: Int64? = nil, pageSize: Int64? = nil, taskIds: String? = nil, chargeType: XeroProjectsContracts.API.Projects.Tasks.Request.ListQuery.ChargeType? = nil) {
            self.page = page
            self.pageSize = pageSize
            self.taskIds = taskIds
            self.chargeType = chargeType
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var rate: Xero.Projects.Amount
        @Named("chargeType")
        public var chargeType: XeroProjectsContracts.API.Projects.Tasks.Request.Create.ChargeType
        @Named("estimateMinutes")
        public var estimateMinutes: Int64?

        public init(name: String, rate: Xero.Projects.Amount, chargeType: XeroProjectsContracts.API.Projects.Tasks.Request.Create.ChargeType, estimateMinutes: Int64? = nil) {
            self.name = name
            self.rate = rate
            self.chargeType = chargeType
            self.estimateMinutes = estimateMinutes
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var rate: Xero.Projects.Amount
        @Named("chargeType")
        public var chargeType: XeroProjectsContracts.API.Projects.Tasks.Request.Update.ChargeType
        @Named("estimateMinutes")
        public var estimateMinutes: Int64?

        public init(name: String, rate: Xero.Projects.Amount, chargeType: XeroProjectsContracts.API.Projects.Tasks.Request.Update.ChargeType, estimateMinutes: Int64? = nil) {
            self.name = name
            self.rate = rate
            self.chargeType = chargeType
            self.estimateMinutes = estimateMinutes
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.ListQuery.ChargeType {
    public var description: String { rawValue }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.ListQuery {
    public enum ChargeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case time = "TIME"
        case fixed = "FIXED"
        case nonChargeable = "NON_CHARGEABLE"
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.Create.ChargeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIME": .time
            case "FIXED": .fixed
            case "NON_CHARGEABLE": .nonChargeable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .time: "TIME"
        case .fixed: "FIXED"
        case .nonChargeable: "NON_CHARGEABLE"
        case .other(let value): value
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.Create {
    public enum ChargeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case time
        case fixed
        case nonChargeable
        case other(String)
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.Update.ChargeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIME": .time
            case "FIXED": .fixed
            case "NON_CHARGEABLE": .nonChargeable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .time: "TIME"
        case .fixed: "FIXED"
        case .nonChargeable: "NON_CHARGEABLE"
        case .other(let value): value
        }
    }
}

extension XeroProjectsContracts.API.Projects.Tasks.Request.Update {
    public enum ChargeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case time
        case fixed
        case nonChargeable
        case other(String)
    }
}
