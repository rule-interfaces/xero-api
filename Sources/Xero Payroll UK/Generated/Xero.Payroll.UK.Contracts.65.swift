public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Deduction: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func deduction(_ deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Deduction { .init(contract: contract, deductionId: deductionId) }
}

extension Xero.Payroll.UK.Path.Deduction {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.DeductionObject { try await self.contract.deductions.get(deductionId: self.deductionId) }
}
