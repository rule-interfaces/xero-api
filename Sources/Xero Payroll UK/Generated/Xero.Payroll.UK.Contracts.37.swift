public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct Benefits: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var benefits: Xero.Payroll.UK.Path.Benefits { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.Benefits {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.Benefits {
        try await self.contract.benefits.list(XeroPayrollUKContracts.API.Benefits.Request.ListQuery(page: page))
    }

    public func create(
        name: String,
        category: XeroPayrollUKContracts.API.Benefits.Request.Create.Category,
        liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        percentage: Double,
        calculationType: XeroPayrollUKContracts.API.Benefits.Request.Create.CalculationType,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        standardAmount: Double? = nil,
        currentRecord: Bool? = nil,
        subjectToNic: Bool? = nil,
        subjectToPension: Bool? = nil,
        subjectToTax: Bool? = nil,
        isCalculatingOnQualifyingEarnings: Bool? = nil,
        showBalanceToEmployee: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.BenefitObject {
        try await self.contract.benefits.create(
            XeroPayrollUKContracts.API.Benefits.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Benefits.Request.Create(
                name: name,
                category: category,
                liabilityAccountId: liabilityAccountId,
                expenseAccountId: expenseAccountId,
                percentage: percentage,
                calculationType: calculationType,
                id: id,
                standardAmount: standardAmount,
                currentRecord: currentRecord,
                subjectToNic: subjectToNic,
                subjectToPension: subjectToPension,
                subjectToTax: subjectToTax,
                isCalculatingOnQualifyingEarnings: isCalculatingOnQualifyingEarnings,
                showBalanceToEmployee: showBalanceToEmployee
            )
        )
    }
}
