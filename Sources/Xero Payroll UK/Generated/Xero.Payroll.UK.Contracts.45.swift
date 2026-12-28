public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct PayRuns: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var payRuns: Xero.Payroll.UK.Path.PayRuns { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.PayRuns {
    public func list(page: Int64? = nil, status: XeroPayrollUKContracts.API.PayRuns.Request.ListQuery.Status? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayRuns {
        try await self.contract.payRuns.list(XeroPayrollUKContracts.API.PayRuns.Request.ListQuery(page: page, status: status))
    }
}
