public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee.PayTemplates {
    public struct Earnings: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee.PayTemplates {
    public var earnings: Xero.Payroll.UK.Path.Employee.PayTemplates.Earnings { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.PayTemplates.Earnings {
    public func create(
        payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ratePerUnit: Double? = nil,
        numberOfUnits: Double? = nil,
        fixedAmount: Double? = nil,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsTemplateObject {
        try await self.contract.employees.payTemplates.earnings.create(
            employeeId: self.employeeId,
            XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Request.Create(
                payTemplateEarningId: payTemplateEarningId,
                ratePerUnit: ratePerUnit,
                numberOfUnits: numberOfUnits,
                fixedAmount: fixedAmount,
                earningsRateId: earningsRateId,
                name: name
            )
        )
    }
}
