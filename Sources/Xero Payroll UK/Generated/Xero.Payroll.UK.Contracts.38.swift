public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Deductions: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var deductions: Xero.Payroll.UK.Path.Deductions { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Deductions {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Deductions {
        try await self.contract.deductions.list(XeroPayrollUKContracts.API.Deductions.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Deductions.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Deductions.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.DeductionObject {
        try await self.contract.deductions.create(headers, request)
    }
}
