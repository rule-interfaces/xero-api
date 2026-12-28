public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Reimbursement: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path {
    public func reimbursement(_ reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Reimbursement { .init(contract: contract, reimbursementId: reimbursementId) }
}

extension Xero.Payroll.UK.Path.Reimbursement {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.ReimbursementObject { try await self.contract.reimbursements.get(reimbursementId: self.reimbursementId) }
}
