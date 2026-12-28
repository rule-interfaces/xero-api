public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct SuperfundProducts: Sendable {
        package let contract: XeroPayrollAUContracts.API
    }
}

extension Xero.Payroll.AU.Path {
    public var superfundProducts: Xero.Payroll.AU.Path.SuperfundProducts { .init(contract: contract) }
}

extension Xero.Payroll.AU.Path.SuperfundProducts {
    public func list(abn: String? = nil, usi: String? = nil) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SuperFundProducts {
        try await self.contract.superfundProducts.list(XeroPayrollAUContracts.API.SuperfundProducts.Request.ListQuery(abn: abn, usi: usi))
    }
}
