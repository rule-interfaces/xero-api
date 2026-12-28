public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public struct Sick: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves {
    public var sick: Xero.Payroll.UK.Path.StatutoryLeaves.Sick { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.StatutoryLeaves.Sick {
    public func create(
        _ headers: XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.StatutoryLeaves.Sick.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EmployeeStatutorySickLeaveObject {
        try await self.contract.statutoryLeaves.sick.create(headers, request)
    }
}
