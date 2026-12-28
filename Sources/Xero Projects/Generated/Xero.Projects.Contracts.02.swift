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

extension XeroProjectsContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Time: Time.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: XeroProjectsContracts.API.Projects.Time.Request.ListQuery
            ) async throws(Xero.Projects.Failure) -> Xero.Projects.TimeEntries
            func create(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroProjectsContracts.API.Projects.Time.Request.CreateHeaders,
                _ request: XeroProjectsContracts.API.Projects.Time.Request.Create
            ) async throws(Xero.Projects.Failure) -> Xero.Projects.TimeEntry
            func get(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, timeEntryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Projects.Failure) -> Xero.Projects.TimeEntry
            func update(
                projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                timeEntryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroProjectsContracts.API.Projects.Time.Request.UpdateHeaders,
                _ request: XeroProjectsContracts.API.Projects.Time.Request.Update
            ) async throws(Xero.Projects.Failure)
            func delete(projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, timeEntryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Projects.Failure)
        }
    }
}

extension XeroProjectsContracts.API.Projects.Time: HTTP.Interface {}

extension XeroProjectsContracts.API.Projects.Time.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Time"
        HTTP.Query.form(XeroProjectsContracts.API.Projects.Time.Request.ListQuery.self)
    }
}

extension XeroProjectsContracts.API.Projects.Time.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Time"
        HTTP.Header.record(XeroProjectsContracts.API.Projects.Time.Request.CreateHeaders.self)
        HTTP.Body.json(XeroProjectsContracts.API.Projects.Time.Request.Create.self)
    }
}

extension XeroProjectsContracts.API.Projects.Time.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Time"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroProjectsContracts.API.Projects.Time.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Time"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroProjectsContracts.API.Projects.Time.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroProjectsContracts.API.Projects.Time.Request.Update.self)
    }
}

extension XeroProjectsContracts.API.Projects.Time.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "projects.xro/2.0/Projects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Time"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroProjectsContracts.API.Projects.Time {
    public enum Request {}
}

extension XeroProjectsContracts.API.Projects.Time.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("userId")
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("taskId")
        public var taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("invoiceId")
        public var invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("contactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?
        public var states: [String]?
        @Named("isChargeable")
        public var isChargeable: Bool?
        @Named("dateAfterUtc")
        public var dateAfterUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateBeforeUtc")
        public var dateBeforeUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            states: [String]? = nil,
            isChargeable: Bool? = nil,
            dateAfterUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateBeforeUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.userId = userId
            self.taskId = taskId
            self.invoiceId = invoiceId
            self.contactId = contactId
            self.page = page
            self.pageSize = pageSize
            self.states = states
            self.isChargeable = isChargeable
            self.dateAfterUtc = dateAfterUtc
            self.dateBeforeUtc = dateBeforeUtc
        }
    }
}

extension XeroProjectsContracts.API.Projects.Time.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Time.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("taskId")
        public var taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("dateUtc")
        public var dateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var duration: Int64
        public var description: String?

        public init(
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            dateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            duration: Int64,
            description: String? = nil
        ) {
            self.userId = userId
            self.taskId = taskId
            self.dateUtc = dateUtc
            self.duration = duration
            self.description = description
        }
    }
}

extension XeroProjectsContracts.API.Projects.Time.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Time.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("taskId")
        public var taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("dateUtc")
        public var dateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var duration: Int64
        public var description: String?

        public init(
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            dateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            duration: Int64,
            description: String? = nil
        ) {
            self.userId = userId
            self.taskId = taskId
            self.dateUtc = dateUtc
            self.duration = duration
            self.description = description
        }
    }
}

extension XeroProjectsContracts.API.Projects.Time.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroProjectsContracts.API.Projects.Time.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroProjectsContracts.API.Projects.Time.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroProjectsContracts.API.Projects.Time.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
