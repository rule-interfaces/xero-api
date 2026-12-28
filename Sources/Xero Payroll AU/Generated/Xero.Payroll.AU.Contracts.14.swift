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
        _ query: XeroPayrollAUContracts.API.Employees.Request.ListQuery,
        _ headers: XeroPayrollAUContracts.API.Employees.Request.ListHeaders
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees {
        try await self.contract.employees.list(query, headers)
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.Employees.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.Employee]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Employees {
        try await self.contract.employees.create(headers, request)
    }
}
