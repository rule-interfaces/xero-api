public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct PayRun: Sendable {
        package let contract: XeroPayrollAUContracts.API
        package let payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.Path {
    public func payRun(_ payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.Path.PayRun { .init(contract: contract, payRunId: payRunId) }
}

extension Xero.Payroll.AU.Path.PayRun {
    public func get() async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayRuns { try await self.contract.payRuns.get(payRunId: self.payRunId) }

    public func update(_ headers: XeroPayrollAUContracts.API.PayRuns.Request.UpdateHeaders, _ request: [Xero.Payroll.AU.PayRun]) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayRuns {
        try await self.contract.payRuns.update(payRunId: self.payRunId, headers, request)
    }
}
