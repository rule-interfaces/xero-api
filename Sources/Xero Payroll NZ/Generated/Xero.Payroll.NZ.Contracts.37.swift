public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct PayRuns: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var payRuns: Xero.Payroll.NZ.Path.PayRuns { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.PayRuns {
    public func list(page: Int64? = nil, status: XeroPayrollNZContracts.API.PayRuns.Request.ListQuery.Status? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRuns {
        try await self.contract.payRuns.list(XeroPayrollNZContracts.API.PayRuns.Request.ListQuery(page: page, status: status))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.PayRuns.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.PayRuns.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunObject {
        try await self.contract.payRuns.create(headers, request)
    }
}
