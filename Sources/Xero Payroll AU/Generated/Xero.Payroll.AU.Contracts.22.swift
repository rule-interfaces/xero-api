public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct Superfunds: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var superfunds: Xero.Payroll.AU.Path.Superfunds { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.Superfunds {
    public func list(
        _ query: XeroPayrollAUContracts.API.Superfunds.Request.ListQuery,
        _ headers: XeroPayrollAUContracts.API.Superfunds.Request.ListHeaders
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SuperFunds {
        try await self.contract.superfunds.list(query, headers)
    }

    public func create(
        _ headers: XeroPayrollAUContracts.API.Superfunds.Request.CreateHeaders,
        _ request: [Xero.Payroll.AU.SuperFund]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SuperFunds {
        try await self.contract.superfunds.create(headers, request)
    }
}
