public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct OpeningBalances: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var openingBalances: Xero.Payroll.NZ.Path.Employee.OpeningBalances { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.OpeningBalances {
    public func list() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeOpeningBalancesObject { try await self.contract.employees.openingBalances.list(employeeId: self.employeeId) }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Employees.OpeningBalances.Request.CreateHeaders,
        _ request: [Xero.Payroll.NZ.EmployeeOpeningBalance]
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeOpeningBalancesObject {
        try await self.contract.employees.openingBalances.create(employeeId: self.employeeId, headers, request)
    }
}
