public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct EarningsRate: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func earningsRate(_ earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.EarningsRate { .init(contract: contract, earningsRateId: earningsRateId) }
}

extension Xero.Payroll.UK.Path.EarningsRate {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsRateObject { try await self.contract.earningsRates.get(earningsRateId: self.earningsRateId) }
}
