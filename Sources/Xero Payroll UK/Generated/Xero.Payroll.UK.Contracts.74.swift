public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct PayRun: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func payRun(_ payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.PayRun { .init(contract: contract, payRunId: payRunId) }
}

extension Xero.Payroll.UK.Path.PayRun {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayRunObject { try await self.contract.payRuns.get(payRunId: self.payRunId) }
}
