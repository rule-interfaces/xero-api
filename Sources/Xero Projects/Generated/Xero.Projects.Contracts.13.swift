public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Projects_Types

extension Xero.Projects.Path.Project {
    public struct TimeEntry: Sendable {
        package let contract: XeroProjectsContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let timeEntryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Projects.Path.Project {
    public func timeEntry(_ timeEntryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Projects.Path.Project.TimeEntry { .init(contract: contract, projectId: projectId, timeEntryId: timeEntryId) }
}

extension Xero.Projects.Path.Project.TimeEntry {
    public func get() async throws(Xero.Projects.Failure) -> Xero.Projects.TimeEntry { try await self.contract.projects.time.get(projectId: self.projectId, timeEntryId: self.timeEntryId) }

    public func update(
        userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        dateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        duration: Int64,
        description: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Projects.Failure) {
        try await self.contract.projects.time.update(
            projectId: self.projectId,
            timeEntryId: self.timeEntryId,
            XeroProjectsContracts.API.Projects.Time.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroProjectsContracts.API.Projects.Time.Request.Update(userId: userId, taskId: taskId, dateUtc: dateUtc, duration: duration, description: description)
        )
    }

    public func delete() async throws(Xero.Projects.Failure) { try await self.contract.projects.time.delete(projectId: self.projectId, timeEntryId: self.timeEntryId) }
}
