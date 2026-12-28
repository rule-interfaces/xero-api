public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_AU_Types

extension Xero.Payroll.AU.Path {
    public struct PayslipStep: Sendable {
        package let contract: XeroPayrollAUContracts.API
        package let payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.AU.Path {
    public func payslip(_ payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.AU.Path.PayslipStep { .init(contract: contract, payslipId: payslipId) }
}

extension Xero.Payroll.AU.Path.PayslipStep {
    public func get() async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.PayslipObject { try await self.contract.payslip.get(payslipId: self.payslipId) }

    public func update(
        _ headers: XeroPayrollAUContracts.API.Payslip.Request.UpdateHeaders,
        _ request: [Xero.Payroll.AU.PayslipLines]
    ) async throws(Xero.Payroll.AU.Failure) -> Xero.Payroll.AU.Payslips {
        try await self.contract.payslip.update(payslipId: self.payslipId, headers, request)
    }
}
