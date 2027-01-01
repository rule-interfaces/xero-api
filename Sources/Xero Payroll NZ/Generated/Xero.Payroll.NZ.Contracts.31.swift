public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct Superannuations: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var superannuations: Xero.Payroll.NZ.Path.Superannuations { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.Superannuations {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.Superannuations {
        try await self.contract.superannuations.list(XeroPayrollNZContracts.API.Superannuations.Request.ListQuery(page: page))
    }

    public func create(
        name: String,
        category: XeroPayrollNZContracts.API.Superannuations.Request.Create.Category,
        liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        calculationTypeNz: XeroPayrollNZContracts.API.Superannuations.Request.Create.CalculationTypeNZ? = nil,
        standardAmount: Double? = nil,
        percentage: Double? = nil,
        companyMax: Double? = nil,
        currentRecord: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SuperannuationObject {
        try await self.contract.superannuations.create(
            XeroPayrollNZContracts.API.Superannuations.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Superannuations.Request.Create(
                name: name,
                category: category,
                liabilityAccountId: liabilityAccountId,
                expenseAccountId: expenseAccountId,
                id: id,
                calculationTypeNz: calculationTypeNz,
                standardAmount: standardAmount,
                percentage: percentage,
                companyMax: companyMax,
                currentRecord: currentRecord
            )
        )
    }
}
