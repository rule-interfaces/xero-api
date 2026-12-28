public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct SuperFund: Sendable {
        package let contract: XeroPayrollAUContracts.API
        package let superFundId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.Path {
    public func superFund(_ superFundId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.Path.SuperFund { .init(contract: contract, superFundId: superFundId) }
}

extension Xero.Payroll.AU.Path.SuperFund {
    public func get() async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SuperFunds { try await self.contract.superfunds.get(superFundId: self.superFundId) }

    public func update(
        _ headers: XeroPayrollAUContracts.API.Superfunds.Request.UpdateHeaders,
        _ request: [Xero.Payroll.AU.SuperFund]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.SuperFunds {
        try await self.contract.superfunds.update(superFundId: self.superFundId, headers, request)
    }
}
