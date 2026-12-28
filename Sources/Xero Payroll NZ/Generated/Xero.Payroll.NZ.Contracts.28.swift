public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Employees: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var employees: Xero.Payroll.NZ.Path.Employees { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Employees {
    public func list(filter: String? = nil, page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Employees {
        try await self.contract.employees.list(XeroPayrollNZContracts.API.Employees.Request.ListQuery(filter: filter, page: page))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Employees.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Employees.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeObject {
        try await self.contract.employees.create(headers, request)
    }
}
