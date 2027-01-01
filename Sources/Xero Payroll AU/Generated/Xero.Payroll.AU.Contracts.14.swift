public import Coder
public import IETF_RFC_3339
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Employees: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var employees: Xero.Payroll.AU.Path.Employees { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.Employees {
    public func list(
        where: String? = nil,
        order: String? = nil,
        page: Int64? = nil,
        ifModifiedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees {
        try await self.contract.employees.list(
            XeroPayrollAUContracts.API.Employees.Request.ListQuery(where: `where`, order: order, page: page),
            XeroPayrollAUContracts.API.Employees.Request.ListHeaders(ifModifiedSince: ifModifiedSince)
        )
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.Employees.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.Employee]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees {
        try await self.contract.employees.create(headers, request)
    }
}
