public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import IETF_RFC_4648
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_4648
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Xero_Files_Types

extension XeroFilesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: XeroFilesContracts.API.Files.Content { get }
            var associations: XeroFilesContracts.API.Files.Associations { get }
            func list(_ query: XeroFilesContracts.API.Files.Request.ListQuery) async throws(Xero.Files.Failure) -> Xero.Files.Files
            func create(
                _ headers: XeroFilesContracts.API.Files.Request.CreateHeaders2,
                _ request: XeroFilesContracts.API.Files.Request.CreateHeaders
            ) async throws(Xero.Files.Failure) -> Xero.Files.FileObject
            func get(fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Files.Failure) -> Xero.Files.FileObject
            func update(
                fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroFilesContracts.API.Files.Request.UpdateHeaders,
                _ request: XeroFilesContracts.API.Files.Request.Update
            ) async throws(Xero.Files.Failure) -> Xero.Files.FileObject
            func delete(fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Files.Failure)
            func create(
                folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: XeroFilesContracts.API.Files.Request.CreateFolderIdHeaders,
                _ request: XeroFilesContracts.API.Files.Request.CreateFolderId
            ) async throws(Xero.Files.Failure) -> Xero.Files.FileObject
        }
    }
}

extension XeroFilesContracts.API.Files: HTTP.Interface {}

extension XeroFilesContracts.API.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files.xro/1.0/Files"
        HTTP.Query.form(XeroFilesContracts.API.Files.Request.ListQuery.self)
    }
}

extension XeroFilesContracts.API.Files.CreateHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "files.xro/1.0/Files"
        HTTP.Header.record(XeroFilesContracts.API.Files.Request.CreateHeaders2.self)
        HTTP.Body.multipart(XeroFilesContracts.API.Files.Request.CreateHeaders.self)
    }
}

extension XeroFilesContracts.API.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files.xro/1.0/Files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroFilesContracts.API.Files.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "files.xro/1.0/Files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroFilesContracts.API.Files.Request.UpdateHeaders.self)
        HTTP.Body.json(XeroFilesContracts.API.Files.Request.Update.self)
    }
}

extension XeroFilesContracts.API.Files.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "files.xro/1.0/Files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroFilesContracts.API.Files.CreateFolderId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "files.xro/1.0/Files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(XeroFilesContracts.API.Files.Request.CreateFolderIdHeaders.self)
        HTTP.Body.multipart(XeroFilesContracts.API.Files.Request.CreateFolderId.self)
    }
}

extension XeroFilesContracts.API.Files {
    public enum Request {}
}

extension XeroFilesContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pagesize: Int64?
        public var page: Int64?
        public var sort: XeroFilesContracts.API.Files.Request.ListQuery.Sort?
        public var direction: XeroFilesContracts.API.Files.Request.ListQuery.Direction?

        public init(
            pagesize: Int64? = nil,
            page: Int64? = nil,
            sort: XeroFilesContracts.API.Files.Request.ListQuery.Sort? = nil,
            direction: XeroFilesContracts.API.Files.Request.ListQuery.Direction? = nil
        ) {
            self.pagesize = pagesize
            self.page = page
            self.sort = sort
            self.direction = direction
        }
    }
}

extension XeroFilesContracts.API.Files.Request {
    public struct CreateHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Files.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var body: IETF.RFC.`4648`.Base64.Bytes
        public var name: String
        public var filename: String
        public var mimeType: String?

        public init(body: IETF.RFC.`4648`.Base64.Bytes, name: String, filename: String, mimeType: String? = nil) {
            self.body = body
            self.name = name
            self.filename = filename
            self.mimeType = mimeType
        }
    }
}

extension XeroFilesContracts.API.Files.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("MimeType")
        public var mimeType: String?
        @Named("Size")
        public var size: Int64?
        @Named("CreatedDateUtc")
        public var createdDateUtc: String?
        @Named("UpdatedDateUtc")
        public var updatedDateUtc: String?
        @Named("User")
        public var user: Xero.Files.User?
        @Named("Id")
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("FolderId")
        public var folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            name: String? = nil,
            mimeType: String? = nil,
            size: Int64? = nil,
            createdDateUtc: String? = nil,
            updatedDateUtc: String? = nil,
            user: Xero.Files.User? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.name = name
            self.mimeType = mimeType
            self.size = size
            self.createdDateUtc = createdDateUtc
            self.updatedDateUtc = updatedDateUtc
            self.user = user
            self.id = id
            self.folderId = folderId
        }
    }
}

extension XeroFilesContracts.API.Files.Request {
    public struct CreateFolderIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Files.Request {
    public struct CreateFolderId: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var body: IETF.RFC.`4648`.Base64.Bytes
        public var name: String
        public var filename: String
        public var mimeType: String?

        public init(body: IETF.RFC.`4648`.Base64.Bytes, name: String, filename: String, mimeType: String? = nil) {
            self.body = body
            self.name = name
            self.filename = filename
            self.mimeType = mimeType
        }
    }
}

extension XeroFilesContracts.API.Files.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension XeroFilesContracts.API.Files.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension XeroFilesContracts.API.Files.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name = "Name"
        case size = "Size"
        case createdDateUtc = "CreatedDateUTC"
    }
}

extension XeroFilesContracts.API.Files.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension XeroFilesContracts.API.Files.Request.CreateHeaders2 {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroFilesContracts.API.Files.Request.CreateHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Files.Request.CreateHeaders {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(body: values.body, name: values.name, filename: values.filename, mimeType: values.mimeType)
    }

    public var values: Values { .init(body: body, name: name, filename: filename, mimeType: mimeType) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension XeroFilesContracts.API.Files.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var body: IETF.RFC.`4648`.Base64.Bytes
        public var name: String
        public var filename: String
        @Named("mimeType")
        public var mimeType: String?

        public init(body: IETF.RFC.`4648`.Base64.Bytes, name: String, filename: String, mimeType: String? = nil) {
            self.body = body
            self.name = name
            self.filename = filename
            self.mimeType = mimeType
        }
    }
}

extension XeroFilesContracts.API.Files.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroFilesContracts.API.Files.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Files.Request.CreateFolderIdHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XeroFilesContracts.API.Files.Request.CreateFolderIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension XeroFilesContracts.API.Files.Request.CreateFolderId {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(body: values.body, name: values.name, filename: values.filename, mimeType: values.mimeType)
    }

    public var values: Values { .init(body: body, name: name, filename: filename, mimeType: mimeType) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension XeroFilesContracts.API.Files.Request.CreateFolderId {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var body: IETF.RFC.`4648`.Base64.Bytes
        public var name: String
        public var filename: String
        @Named("mimeType")
        public var mimeType: String?

        public init(body: IETF.RFC.`4648`.Base64.Bytes, name: String, filename: String, mimeType: String? = nil) {
            self.body = body
            self.name = name
            self.filename = filename
            self.mimeType = mimeType
        }
    }
}
