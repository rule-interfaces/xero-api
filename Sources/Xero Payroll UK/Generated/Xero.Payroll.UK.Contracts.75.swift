public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Payslip: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func payslip(_ payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Payslip { .init(contract: contract, payslipId: payslipId) }
}

extension Xero.Payroll.UK.Path.Payslip {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.PayslipObject { try await self.contract.payslips.get(payslipId: self.payslipId) }
}
