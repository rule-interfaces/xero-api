public import Coder
public import IETF_RFC_9562
public import Xero_Projects_Types

extension Xero.Projects.Path.Project {
    public struct Task: Sendable {
        package let contract: XeroProjectsContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Projects.Path.Project {
    public func task(_ taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Projects.Path.Project.Task { .init(contract: contract, projectId: projectId, taskId: taskId) }
}

extension Xero.Projects.Path.Project.Task {
    public func get() async throws(Xero.Projects.Failure) -> Xero.Projects.Task { try await self.contract.projects.tasks.get(projectId: self.projectId, taskId: self.taskId) }

    public func update(
        _ headers: XeroProjectsContracts.API.Projects.Tasks.Request.UpdateHeaders,
        _ request: XeroProjectsContracts.API.Projects.Tasks.Request.Update
    ) async throws(Xero.Projects.Failure) {
        try await self.contract.projects.tasks.update(projectId: self.projectId, taskId: self.taskId, headers, request)
    }

    public func delete() async throws(Xero.Projects.Failure) { try await self.contract.projects.tasks.delete(projectId: self.projectId, taskId: self.taskId) }
}
