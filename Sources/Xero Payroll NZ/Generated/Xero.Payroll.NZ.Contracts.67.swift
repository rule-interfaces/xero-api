public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct PayRun: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func payRun(_ payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.PayRun { .init(contract: contract, payRunId: payRunId) }
}

extension Xero.Payroll.NZ.Path.PayRun {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PayRunObject { try await self.contract.payRuns.get(payRunId: self.payRunId) }
}
