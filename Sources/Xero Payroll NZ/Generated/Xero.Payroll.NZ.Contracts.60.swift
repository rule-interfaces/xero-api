public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct EarningsRate: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func earningsRate(_ earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.EarningsRate { .init(contract: contract, earningsRateId: earningsRateId) }
}

extension Xero.Payroll.NZ.Path.EarningsRate {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsRateObject { try await self.contract.earningsRates.get(earningsRateId: self.earningsRateId) }
}
