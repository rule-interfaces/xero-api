public import Coder
public import IETF_RFC_9562
public import Xero_Projects_Types

extension Xero.Projects.Path.Project {
    public struct Tasks: Sendable {
        package let contract: XeroProjectsContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Projects.Path.Project {
    public var tasks: Xero.Projects.Path.Project.Tasks { .init(contract: contract, projectId: projectId) }
}

extension Xero.Projects.Path.Project.Tasks {
    public func list(
        page: Int64? = nil,
        pageSize: Int64? = nil,
        taskIds: String? = nil,
        chargeType: XeroProjectsContracts.API.Projects.Tasks.Request.ListQuery.ChargeType? = nil
    ) async throws(Xero.Projects.Failure) -> Xero.Projects.Tasks {
        try await self.contract.projects.tasks.list(
            projectId: self.projectId,
            XeroProjectsContracts.API.Projects.Tasks.Request.ListQuery(page: page, pageSize: pageSize, taskIds: taskIds, chargeType: chargeType)
        )
    }

    public func create(
        name: String,
        rate: Xero.Projects.Amount,
        chargeType: XeroProjectsContracts.API.Projects.Tasks.Request.Create.ChargeType,
        estimateMinutes: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Projects.Failure) -> Xero.Projects.Task {
        try await self.contract.projects.tasks.create(
            projectId: self.projectId,
            XeroProjectsContracts.API.Projects.Tasks.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroProjectsContracts.API.Projects.Tasks.Request.Create(name: name, rate: rate, chargeType: chargeType, estimateMinutes: estimateMinutes)
        )
    }
}
