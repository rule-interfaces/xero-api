public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Projects_Types

extension Xero.Projects.Path.Project {
    public struct Time: Sendable {
        package let contract: XeroProjectsContracts.API
        package let projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Projects.Path.Project {
    public var time: Xero.Projects.Path.Project.Time { .init(contract: contract, projectId: projectId) }
}

extension Xero.Projects.Path.Project.Time {
    public func list(
        userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        invoiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        page: Int64? = nil,
        pageSize: Int64? = nil,
        states: [String]? = nil,
        isChargeable: Bool? = nil,
        dateAfterUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateBeforeUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Projects.Failure) -> Xero.Projects.TimeEntries {
        try await self.contract.projects.time.list(
            projectId: self.projectId,
            XeroProjectsContracts.API.Projects.Time.Request.ListQuery(
                userId: userId,
                taskId: taskId,
                invoiceId: invoiceId,
                contactId: contactId,
                page: page,
                pageSize: pageSize,
                states: states,
                isChargeable: isChargeable,
                dateAfterUtc: dateAfterUtc,
                dateBeforeUtc: dateBeforeUtc
            )
        )
    }

    public func create(
        userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        dateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        duration: Int64,
        description: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Projects.Failure) -> Xero.Projects.TimeEntry {
        try await self.contract.projects.time.create(
            projectId: self.projectId,
            XeroProjectsContracts.API.Projects.Time.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroProjectsContracts.API.Projects.Time.Request.Create(userId: userId, taskId: taskId, dateUtc: dateUtc, duration: duration, description: description)
        )
    }
}
