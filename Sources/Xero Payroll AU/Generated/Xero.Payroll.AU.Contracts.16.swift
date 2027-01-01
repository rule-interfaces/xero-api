public import Coder
public import IETF_RFC_3339
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path.LeaveApplications {
    public struct V2: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path.LeaveApplications {
    public var v2: Xero.Payroll.AU.Path.LeaveApplications.V2 { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.LeaveApplications.V2 {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.LeaveApplications {
        try await self.contract.leaveApplications.v2.list(
            XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListQuery(where: `where`, order: order, page: page),
            XeroPayrollAUContracts.API.LeaveApplications.V2.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }
}
