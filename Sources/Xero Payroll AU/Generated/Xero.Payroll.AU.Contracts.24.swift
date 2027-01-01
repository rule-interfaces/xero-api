public import Coder
public import IETF_RFC_3339
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Timesheets: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var timesheets: Xero.Payroll.AU.Path.Timesheets { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.Timesheets {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Timesheets {
        try await self.contract.timesheets.list(
            XeroPayrollAUContracts.API.Timesheets.Request.ListQuery(where: `where`, order: order, page: page),
            XeroPayrollAUContracts.API.Timesheets.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.Timesheets.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.Timesheet]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Timesheets {
        try await self.contract.timesheets.create(headers, request)
    }
}
