public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct EarningsRates: Sendable {
        package let contract: XeroPayrollNZContracts.API
    }
}

extension Xero.Payroll.NZ.Path {
    public var earningsRates: Xero.Payroll.NZ.Path.EarningsRates { .init(contract: contract) }
}

extension Xero.Payroll.NZ.Path.EarningsRates {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsRates {
        try await self.contract.earningsRates.list(XeroPayrollNZContracts.API.EarningsRates.Request.ListQuery(page: page))
    }

    public func create(
        name: String,
        earningsType: XeroPayrollNZContracts.API.EarningsRates.Request.Create.EarningsType,
        rateType: XeroPayrollNZContracts.API.EarningsRates.Request.Create.RateType,
        typeOfUnits: String,
        expenseAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        currentRecord: Bool? = nil,
        ratePerUnit: Double? = nil,
        multipleOfOrdinaryEarningsRate: Double? = nil,
        fixedAmount: Double? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EarningsRateObject {
        try await self.contract.earningsRates.create(
            XeroPayrollNZContracts.API.EarningsRates.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.EarningsRates.Request.Create(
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
