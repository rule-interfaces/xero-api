public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct PayRuns: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var payRuns: Xero.Payroll.AU.Path.PayRuns { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.PayRuns {
    public func list(
        _ query: XeroPayrollAUContracts.API.PayRuns.Request.ListQuery,
        _ headers: XeroPayrollAUContracts.API.PayRuns.Request.ListHeaders
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayRuns {
        try await self.contract.payRuns.list(query, headers)
    }

    public func create(_ headers: XeroPayrollAUContracts.API.PayRuns.Request.CreateHeaders, _ request: [Xero.Payroll.AU.PayRun]) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayRuns {
        try await self.contract.payRuns.create(headers, request)
    }
}
