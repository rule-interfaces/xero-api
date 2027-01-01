public import Coder
public import IETF_RFC_3339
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

    public func update(
        name: String,
        contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        estimateAmount: Double? = nil,
        deadlineUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Projects.Failure) {
        try await self.contract.projects.update(
            projectId: self.projectId,
            XeroProjectsContracts.API.Projects.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroProjectsContracts.API.Projects.Request.Update(name: name, contactId: contactId, estimateAmount: estimateAmount, deadlineUtc: deadlineUtc)
        )
    }

    public func updateProjectId(status: XeroProjectsContracts.API.Projects.Request.UpdateProjectId.Status, idempotencyKey: String? = nil) async throws(Xero.Projects.Failure) {
        try await self.contract.projects.updateProjectId(
            projectId: self.projectId,
            XeroProjectsContracts.API.Projects.Request.UpdateProjectIdHeaders(idempotencyKey: idempotencyKey),
            XeroProjectsContracts.API.Projects.Request.UpdateProjectId(status: status)
        )
    }
}
