public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Reimbursements: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var reimbursements: Xero.Payroll.NZ.Path.Reimbursements { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Reimbursements {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Reimbursements {
        try await self.contract.reimbursements.list(XeroPayrollNZContracts.API.Reimbursements.Request.ListQuery(page: page))
    }

    public func create(
        name: String,
        accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        reimbursementId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        currentRecord: Bool? = nil,
        reimbursementCategory: XeroPayrollNZContracts.API.Reimbursements.Request.Create.ReimbursementCategory? = nil,
        calculationType: XeroPayrollNZContracts.API.Reimbursements.Request.Create.CalculationType? = nil,
        standardAmount: String? = nil,
        standardTypeOfUnits: XeroPayrollNZContracts.API.Reimbursements.Request.Create.StandardTypeOfUnits? = nil,
        standardRatePerUnit: Double? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.ReimbursementObject {
        try await self.contract.reimbursements.create(
            XeroPayrollNZContracts.API.Reimbursements.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Reimbursements.Request.Create(
                name: name,
                accountId: accountId,
                reimbursementId: reimbursementId,
                currentRecord: currentRecord,
                reimbursementCategory: reimbursementCategory,
                calculationType: calculationType,
                standardAmount: standardAmount,
                standardTypeOfUnits: standardTypeOfUnits,
                standardRatePerUnit: standardRatePerUnit
            )
        )
    }
}
