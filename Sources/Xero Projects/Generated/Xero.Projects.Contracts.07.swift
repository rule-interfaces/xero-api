public import Coder
public import IETF_RFC_9562
public import Xero_Projects_Types

extension Xero.Projects.Path {
    public struct Projects: Sendable {
        package let contract: XeroProjectsContracts.API
    }
}

extension Xero.Projects.Path {
    public var projects: Xero.Projects.Path.Projects { .init(contract: contract) }
}

extension Xero.Projects.Path.Projects {
    public func list(
        projectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        states: String? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Xero.Projects.Failure) -> Xero.Projects.Projects {
        try await self.contract.projects.list(XeroProjectsContracts.API.Projects.Request.ListQuery(projectIds: projectIds, contactId: contactId, states: states, page: page, pageSize: pageSize))
    }

    public func create(
        _ headers: XeroProjectsContracts.API.Projects.Request.CreateHeaders,
        _ request: XeroProjectsContracts.API.Projects.Request.Create
    ) async throws(Xero.Projects.Failure) -> Xero.Projects.Project {
        try await self.contract.projects.create(headers, request)
    }
}
