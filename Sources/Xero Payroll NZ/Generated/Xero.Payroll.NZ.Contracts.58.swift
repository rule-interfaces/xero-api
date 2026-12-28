public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct StatutoryDeduction: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func statutoryDeduction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.StatutoryDeduction { .init(contract: contract, id: id) }
}

extension Xero.Payroll.NZ.Path.StatutoryDeduction {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.StatutoryDeductionObject { try await self.contract.statutoryDeductions.get(id: self.id) }
}
