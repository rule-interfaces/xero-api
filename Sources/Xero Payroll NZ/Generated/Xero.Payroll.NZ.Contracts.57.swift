public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Deduction: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func deduction(_ deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Deduction { .init(contract: contract, deductionId: deductionId) }
}

extension Xero.Payroll.NZ.Path.Deduction {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.DeductionObject { try await self.contract.deductions.get(deductionId: self.deductionId) }
}
