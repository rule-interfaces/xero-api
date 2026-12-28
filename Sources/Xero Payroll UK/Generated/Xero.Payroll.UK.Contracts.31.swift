public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Employees: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var employees: Xero.Payroll.UK.Path.Employees { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Employees {
    public func list(filter: String? = nil, page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Employees {
        try await self.contract.employees.list(XeroPayrollUKContracts.API.Employees.Request.ListQuery(filter: filter, page: page))
    }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Employees.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Employees.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeObject {
        try await self.contract.employees.create(headers, request)
    }
}
