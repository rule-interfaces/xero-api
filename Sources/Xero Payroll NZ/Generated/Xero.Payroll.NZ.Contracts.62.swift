public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Reimbursement: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func reimbursement(_ reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Reimbursement { .init(contract: contract, reimbursementId: reimbursementId) }
}

extension Xero.Payroll.NZ.Path.Reimbursement {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.ReimbursementObject { try await self.contract.reimbursements.get(reimbursementId: self.reimbursementId) }
}
