public import Xero_Projects_Types

extension Xero.Projects.Path {
    public struct ProjectsUsers: Sendable {
        package let contract: XeroProjectsContracts.API
    }
}

extension Xero.Projects.Path {
    public var projectsUsers: Xero.Projects.Path.ProjectsUsers { .init(contract: contract) }
}

extension Xero.Projects.Path.ProjectsUsers {
    public func list(page: Int64? = nil, pageSize: Int64? = nil) async throws(Xero.Projects.Failure) -> Xero.Projects.ProjectUsers {
        try await self.contract.projectsUsers.list(XeroProjectsContracts.API.ProjectsUsers.Request.ListQuery(page: page, pageSize: pageSize))
    }
}
