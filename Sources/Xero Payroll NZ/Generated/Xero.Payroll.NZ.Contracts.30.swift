public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct StatutoryDeductions: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var statutoryDeductions: Xero.Payroll.NZ.Path.StatutoryDeductions { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.StatutoryDeductions {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.StatutoryDeductions {
        try await self.contract.statutoryDeductions.list(XeroPayrollNZContracts.API.StatutoryDeductions.Request.ListQuery(page: page))
    }
}
