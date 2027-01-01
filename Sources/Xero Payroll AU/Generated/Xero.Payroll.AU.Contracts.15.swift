public import Coder
public import IETF_RFC_3339
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct LeaveApplications: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var leaveApplications: Xero.Payroll.AU.Path.LeaveApplications { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.LeaveApplications {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.list(
            XeroPayrollAUContracts.API.LeaveApplications.Request.ListQuery(where: `where`, order: order, page: page),
            XeroPayrollAUContracts.API.LeaveApplications.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.LeaveApplications.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.LeaveApplication]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.create(headers, request)
    }
}
