public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Deductions: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var deductions: Xero.Payroll.NZ.Path.Deductions { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Deductions {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Deductions {
        try await self.contract.deductions.list(XeroPayrollNZContracts.API.Deductions.Request.ListQuery(page: page))
    }

    public func create(
        deductionName: String,
        deductionCategory: XeroPayrollNZContracts.API.Deductions.Request.Create.DeductionCategory,
        liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        currentRecord: Bool? = nil,
        standardAmount: Double? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.DeductionObject {
        try await self.contract.deductions.create(
            XeroPayrollNZContracts.API.Deductions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Deductions.Request.Create(
                deductionName: deductionName,
                deductionCategory: deductionCategory,
                liabilityAccountId: liabilityAccountId,
                deductionId: deductionId,
                currentRecord: currentRecord,
                standardAmount: standardAmount
            )
        )
    }
}
