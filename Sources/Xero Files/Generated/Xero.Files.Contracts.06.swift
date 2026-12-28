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
public import Xero_Files_Types

extension XeroFilesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroFilesContracts.API.Folders.Request.ListQuery) async throws(Xero.Files.Failure) -> [Xero.Files.Folder]
            func create(_ headers: XeroFilesContracts.API.Folders.Request.CreateHeaders, _ request: XeroFilesContracts.API.Folders.Request.Create) async throws(Xero.Files.Failure) -> Xero.Files.Folder
            func get(folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Files.Failure) -> Xero.Files.Folder
            func update(
                folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroFilesContracts.API.Folders.Request.UpdateHeaders,
                _ request: XeroFilesContracts.API.Folders.Request.Update
            ) async throws(Xero.Files.Failure) -> Xero.Files.Folder
            func delete(folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Files.Failure)
        }
    }
}

extension XeroFilesContracts.API.Folders: HTTP.Interface {}

extension XeroFilesContracts.API.Folders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files.xro/1.0/Folders"
        HTTP.Query.form(XeroFilesContracts.API.Folders.Request.ListQuery.self)
    }
}

extension XeroFilesContracts.API.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "files.xro/1.0/Folders"
        HTTP.Header.record(XeroFilesContracts.API.Folders.Request.CreateHeaders.self)
        HTTP.Body.json(XeroFilesContracts.API.Folders.Request.Create.self)
    }
}

extension XeroFilesContracts.API.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files.xro/1.0/Folders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroFilesContracts.API.Folders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "files.xro/1.0/Folders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroFilesContracts.API.Folders.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroFilesContracts.API.Folders.Request.Update.self)
    }
}

extension XeroFilesContracts.API.Folders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "files.xro/1.0/Folders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroFilesContracts.API.Folders {
    public enum Request {}
}

extension XeroFilesContracts.API.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sort: XeroFilesContracts.API.Folders.Request.ListQuery.Sort?

        public init(sort: XeroFilesContracts.API.Folders.Request.ListQuery.Sort? = nil) {
            self.sort = sort
        }
    }
}

extension XeroFilesContracts.API.Folders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("FileCount")
        public var fileCount: Int64?
        @Named("Email")
        public var email: String?
        @Named("IsInbox")
        public var isInbox: Bool?
        @Named("Id")
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String? = nil, fileCount: Int64? = nil, email: String? = nil, isInbox: Bool? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.fileCount = fileCount
            self.email = email
            self.isInbox = isInbox
            self.id = id
        }
    }
}

extension XeroFilesContracts.API.Folders.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("FileCount")
        public var fileCount: Int64?
        @Named("Email")
        public var email: String?
        @Named("IsInbox")
        public var isInbox: Bool?
        @Named("Id")
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String? = nil, fileCount: Int64? = nil, email: String? = nil, isInbox: Bool? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.fileCount = fileCount
            self.email = email
            self.isInbox = isInbox
            self.id = id
        }
    }
}

extension XeroFilesContracts.API.Folders.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension XeroFilesContracts.API.Folders.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name = "Name"
        case size = "Size"
        case createdDateUtc = "CreatedDateUTC"
    }
}

extension XeroFilesContracts.API.Folders.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroFilesContracts.API.Folders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Folders.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroFilesContracts.API.Folders.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
