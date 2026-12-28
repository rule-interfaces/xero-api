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
public import Xero_Projects_Types

extension XeroProjectsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var tasks: XeroProjectsContracts.API.Projects.Tasks { get }
            var time: XeroProjectsContracts.API.Projects.Time { get }
            func list(_ query: XeroProjectsContracts.API.Projects.Request.ListQuery) async throws(Xero.Projects.Failure) -> Xero.Projects.Projects
            func create(
                _ headers: XeroProjectsContracts.API.Projects.Request.CreateHeaders,
                _ request: XeroProjectsContracts.API.Projects.Request.Create
            ) async throws(Xero.Projects.Failure) -> Xero.Projects.Project
            func get(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Projects.Failure) -> Xero.Projects.Project
            func update(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroProjectsContracts.API.Projects.Request.UpdateHeaders,
                _ request: XeroProjectsContracts.API.Projects.Request.Update
            ) async throws(Xero.Projects.Failure)
            func updateProjectId(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroProjectsContracts.API.Projects.Request.UpdateProjectIdHeaders,
                _ request: XeroProjectsContracts.API.Projects.Request.UpdateProjectId
            ) async throws(Xero.Projects.Failure)
        }
    }
}

extension XeroProjectsContracts.API.Projects: HTTP.Interface {}

extension XeroProjectsContracts.API.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects.xro/2.0/Projects"
        HTTP.Query.form(XeroProjectsContracts.API.Projects.Request.ListQuery.self)
    }
}

extension XeroProjectsContracts.API.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects.xro/2.0/Projects"
        HTTP.Header.record(XeroProjectsContracts.API.Projects.Request.CreateHeaders.self)
        HTTP.Body.json(XeroProjectsContracts.API.Projects.Request.Create.self)
    }
}

extension XeroProjectsContracts.API.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroProjectsContracts.API.Projects.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroProjectsContracts.API.Projects.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroProjectsContracts.API.Projects.Request.Update.self)
    }
}

extension XeroProjectsContracts.API.Projects.UpdateProjectId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroProjectsContracts.API.Projects.Request.UpdateProjectIdHeaders.self)
        HTTP.Body.json(XeroProjectsContracts.API.Projects.Request.UpdateProjectId.self)
    }
}

extension XeroProjectsContracts.API.Projects {
    public enum Request {}
}

extension XeroProjectsContracts.API.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectIds")
        public var projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("contactID")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var states: String?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(
            projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            states: String? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.projectIds = projectIds
            self.contactId = contactId
            self.states = states
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("contactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("estimateAmount")
        public var estimateAmount: Double?
        @Named("deadlineUtc")
        public var deadlineUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, estimateAmount: Double? = nil, deadlineUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.contactId = contactId
            self.estimateAmount = estimateAmount
            self.deadlineUtc = deadlineUtc
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("contactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("estimateAmount")
        public var estimateAmount: Double?
        @Named("deadlineUtc")
        public var deadlineUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, estimateAmount: Double? = nil, deadlineUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.contactId = contactId
            self.estimateAmount = estimateAmount
            self.deadlineUtc = deadlineUtc
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request {
    public struct UpdateProjectIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProjectId: Hashable, Sendable, JSON.Coded {
        public var status: XeroProjectsContracts.API.Projects.Request.UpdateProjectId.Status

        public init(status: XeroProjectsContracts.API.Projects.Request.UpdateProjectId.Status) {
            self.status = status
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroProjectsContracts.API.Projects.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroProjectsContracts.API.Projects.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request.UpdateProjectIdHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroProjectsContracts.API.Projects.Request.UpdateProjectIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request.UpdateProjectId.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INPROGRESS": .inprogress
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inprogress: "INPROGRESS"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension XeroProjectsContracts.API.Projects.Request.UpdateProjectId {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inprogress
        case closed
        case other(String)
    }
}
