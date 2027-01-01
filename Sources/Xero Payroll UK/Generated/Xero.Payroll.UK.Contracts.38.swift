public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Deductions: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var deductions: Xero.Payroll.UK.Path.Deductions { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Deductions {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Deductions {
        try await self.contract.deductions.list(XeroPayrollUKContracts.API.Deductions.Request.ListQuery(page: page))
    }

    public func create(
        deductionName: String,
        liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        deductionCategory: XeroPayrollUKContracts.API.Deductions.Request.Create.DeductionCategory? = nil,
        currentRecord: Bool? = nil,
        standardAmount: Double? = nil,
        reducesSuperLiability: Bool? = nil,
        reducesTaxLiability: Bool? = nil,
        calculationType: XeroPayrollUKContracts.API.Deductions.Request.Create.CalculationType? = nil,
        percentage: Double? = nil,
        subjectToNic: Bool? = nil,
        subjectToTax: Bool? = nil,
        isReducedByBasicRate: Bool? = nil,
        applyToPensionCalculations: Bool? = nil,
        isCalculatingOnQualifyingEarnings: Bool? = nil,
        isPension: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.DeductionObject {
        try await self.contract.deductions.create(
            XeroPayrollUKContracts.API.Deductions.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Deductions.Request.Create(
                deductionName: deductionName,
                liabilityAccountId: liabilityAccountId,
                deductionId: deductionId,
                deductionCategory: deductionCategory,
                currentRecord: currentRecord,
                standardAmount: standardAmount,
                reducesSuperLiability: reducesSuperLiability,
                reducesTaxLiability: reducesTaxLiability,
                calculationType: calculationType,
                percentage: percentage,
                subjectToNic: subjectToNic,
                subjectToTax: subjectToTax,
                isReducedByBasicRate: isReducedByBasicRate,
                applyToPensionCalculations: applyToPensionCalculations,
                isCalculatingOnQualifyingEarnings: isCalculatingOnQualifyingEarnings,
                isPension: isPension
            )
        )
    }
}
