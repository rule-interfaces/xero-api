public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Xero_Files_Types

extension XeroFilesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Associations: Associations.Interface, Sendable {
        public protocol Interface {
            var count: XeroFilesContracts.API.Associations.Count { get }
            func list(objectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: XeroFilesContracts.API.Associations.Request.ListQuery) async throws(Xero.Files.Failure) -> [Xero.Files.Association]
        }
    }
}

extension XeroFilesContracts.API.Associations: HTTP.Interface {}

extension XeroFilesContracts.API.Associations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("files.xro/1.0/Associations/Count")
        "files.xro/1.0/Associations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(XeroFilesContracts.API.Associations.Request.ListQuery.self)
    }
}

extension XeroFilesContracts.API.Associations {
    public enum Request {}
}

extension XeroFilesContracts.API.Associations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pagesize: Int64?
        public var page: Int64?
        public var sort: XeroFilesContracts.API.Associations.Request.ListQuery.Sort?
        public var direction: XeroFilesContracts.API.Associations.Request.ListQuery.Direction?

        public init(
            pagesize: Int64? = nil,
            page: Int64? = nil,
            sort: XeroFilesContracts.API.Associations.Request.ListQuery.Sort? = nil,
            direction: XeroFilesContracts.API.Associations.Request.ListQuery.Direction? = nil
        ) {
            self.pagesize = pagesize
            self.page = page
            self.sort = sort
            self.direction = direction
        }
    }
}

extension XeroFilesContracts.API.Associations.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension XeroFilesContracts.API.Associations.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension XeroFilesContracts.API.Associations.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name = "Name"
        case size = "Size"
        case createdDateUtc = "CreatedDateUtc"
        case associationDateUtc = "AssociationDateUtc"
    }
}

extension XeroFilesContracts.API.Associations.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}
