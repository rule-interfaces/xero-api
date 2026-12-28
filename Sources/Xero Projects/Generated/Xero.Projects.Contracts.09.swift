public import Coder
public import IETF_RFC_9562
public import Xero_Projects_Types

extension Xero.Projects.Path {
    public struct Project: Sendable {
        package let contract: XeroProjectsContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Projects.Path {
    public func project(_ projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Projects.Path.Project { .init(contract: contract, projectId: projectId) }
}

extension Xero.Projects.Path.Project {
    public func get() async throws(Xero.Projects.Failure) -> Xero.Projects.Project { try await self.contract.projects.get(projectId: self.projectId) }

    public func update(_ headers: XeroProjectsContracts.API.Projects.Request.UpdateHeaders, _ request: XeroProjectsContracts.API.Projects.Request.Update) async throws(Xero.Projects.Failure) {
        try await self.contract.projects.update(projectId: self.projectId, headers, request)
    }

    public func updateProjectId(
        _ headers: XeroProjectsContracts.API.Projects.Request.UpdateProjectIdHeaders,
        _ request: XeroProjectsContracts.API.Projects.Request.UpdateProjectId
    ) async throws(Xero.Projects.Failure) {
        try await self.contract.projects.updateProjectId(projectId: self.projectId, headers, request)
    }
}
