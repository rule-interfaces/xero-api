public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Reimbursements: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var reimbursements: Xero.Payroll.UK.Path.Reimbursements { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Reimbursements {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Reimbursements {
        try await self.contract.reimbursements.list(XeroPayrollUKContracts.API.Reimbursements.Request.ListQuery(page: page))
    }

    public func create(
        name: String,
        accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        currentRecord: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.ReimbursementObject {
        try await self.contract.reimbursements.create(
            XeroPayrollUKContracts.API.Reimbursements.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Reimbursements.Request.Create(name: name, accountId: accountId, reimbursementId: reimbursementId, currentRecord: currentRecord)
        )
    }
}
