public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct EarningsRates: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var earningsRates: Xero.Payroll.UK.Path.EarningsRates { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.EarningsRates {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsRates {
        try await self.contract.earningsRates.list(XeroPayrollUKContracts.API.EarningsRates.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollUKContracts.API.EarningsRates.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.EarningsRates.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsRateObject {
        try await self.contract.earningsRates.create(headers, request)
    }
}
