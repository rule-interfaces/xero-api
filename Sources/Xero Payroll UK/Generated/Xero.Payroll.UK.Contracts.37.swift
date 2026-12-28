public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Benefits: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var benefits: Xero.Payroll.UK.Path.Benefits { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Benefits {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Benefits {
        try await self.contract.benefits.list(XeroPayrollUKContracts.API.Benefits.Request.ListQuery(page: page))
    }

    public func create(
        _ headers: XeroPayrollUKContracts.API.Benefits.Request.CreateHeaders,
        _ request: XeroPayrollUKContracts.API.Benefits.Request.Create
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.BenefitObject {
        try await self.contract.benefits.create(headers, request)
    }
}
