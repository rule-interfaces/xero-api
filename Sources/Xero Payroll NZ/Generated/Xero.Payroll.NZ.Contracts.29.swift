public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Deductions: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var deductions: Xero.Payroll.NZ.Path.Deductions { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Deductions {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Deductions {
        try await self.contract.deductions.list(XeroPayrollNZContracts.API.Deductions.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollNZContracts.API.Deductions.Request.CreateHeaders,
        _ request: XeroPayrollNZContracts.API.Deductions.Request.Create
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.DeductionObject {
        try await self.contract.deductions.create(headers, request)
    }
}
