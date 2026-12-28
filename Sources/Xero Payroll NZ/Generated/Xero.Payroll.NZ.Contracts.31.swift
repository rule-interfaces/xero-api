public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Superannuations: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var superannuations: Xero.Payroll.NZ.Path.Superannuations { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Superannuations {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Superannuations {
        try await self.contract.superannuations.list(XeroPayrollNZContracts.API.Superannuations.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Superannuations.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Superannuations.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SuperannuationObject {
        try await self.contract.superannuations.create(headers, request)
    }
}
