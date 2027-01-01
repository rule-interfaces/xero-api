public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path {
    public struct EarningsRates: Sendable {
        package let contract: XeroPayrollUKContracts.API
    }
}

extension Xero.Payroll.UK.Path {
    public var earningsRates: Xero.Payroll.UK.Path.EarningsRates { .init(contract: contract) }
}

extension Xero.Payroll.UK.Path.EarningsRates {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsRates {
        try await self.contract.earningsRates.list(XeroPayrollUKContracts.API.EarningsRates.Request.ListQuery(page: page))
    }

    public func create(
        name: String,
        earningsType: XeroPayrollUKContracts.API.EarningsRates.Request.Create.EarningsType,
        rateType: XeroPayrollUKContracts.API.EarningsRates.Request.Create.RateType,
        typeOfUnits: String,
        expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        currentRecord: Bool? = nil,
        ratePerUnit: Double? = nil,
        multipleOfOrdinaryEarningsRate: Double? = nil,
        fixedAmount: Double? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsRateObject {
        try await self.contract.earningsRates.create(
            XeroPayrollUKContracts.API.EarningsRates.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.EarningsRates.Request.Create(
                name: name,
                earningsType: earningsType,
                rateType: rateType,
                typeOfUnits: typeOfUnits,
                expenseAccountId: expenseAccountId,
                earningsRateId: earningsRateId,
                currentRecord: currentRecord,
                ratePerUnit: ratePerUnit,
                multipleOfOrdinaryEarningsRate: multipleOfOrdinaryEarningsRate,
                fixedAmount: fixedAmount
            )
        )
    }
}
