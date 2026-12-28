public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct EarningsOrders: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var earningsOrders: Xero.Payroll.UK.Path.EarningsOrders { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.EarningsOrders {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsOrders {
        try await self.contract.earningsOrders.list(XeroPayrollUKContracts.API.EarningsOrders.Request.ListQuery(page: page))
    }
}
