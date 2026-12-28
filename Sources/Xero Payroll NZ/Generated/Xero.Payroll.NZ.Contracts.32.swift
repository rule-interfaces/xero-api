public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct EarningsRates: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var earningsRates: Xero.Payroll.NZ.Path.EarningsRates { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.EarningsRates {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsRates {
        try await self.contract.earningsRates.list(XeroPayrollNZContracts.API.EarningsRates.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.EarningsRates.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.EarningsRates.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsRateObject {
        try await self.contract.earningsRates.create(headers, request)
    }
}
