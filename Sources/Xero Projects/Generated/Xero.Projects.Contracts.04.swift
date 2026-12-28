import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Projects_Types

extension XeroProjectsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProjectsUsers: ProjectsUsers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: XeroProjectsContracts.API.ProjectsUsers.Request.ListQuery) async throws(Xero.Projects.Failure) -> Xero.Projects.ProjectUsers
        }
    }
}

extension XeroProjectsContracts.API.ProjectsUsers: HTTP.Interface {}

extension XeroProjectsContracts.API.ProjectsUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "projects.xro/2.0/ProjectsUsers"
        HTTP.Query.form(XeroProjectsContracts.API.ProjectsUsers.Request.ListQuery.self)
    }
}

extension XeroProjectsContracts.API.ProjectsUsers {
    public enum Request {}
}

extension XeroProjectsContracts.API.ProjectsUsers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("pageSize")
        public var pageSize: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}
