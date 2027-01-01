public import Coder
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee.PayTemplates {
    public struct PayTemplateEarning: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee.PayTemplates {
    public func payTemplateEarning(_ payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Employee.PayTemplates.PayTemplateEarning {
        .init(contract: contract, employeeId: employeeId, payTemplateEarningId: payTemplateEarningId)
    }
}

extension Xero.Payroll.UK.Path.Employee.PayTemplates.PayTemplateEarning {
    public func update(
        payTemplateEarningId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ratePerUnit: Double? = nil,
        numberOfUnits: Double? = nil,
        fixedAmount: Double? = nil,
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        name: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.EarningsTemplateObject {
        try await self.contract.employees.payTemplates.earnings.update(
            employeeId: self.employeeId,
            payTemplateEarningId: self.payTemplateEarningId,
            XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.PayTemplates.Earnings.Request.Update(
                payTemplateEarningId: payTemplateEarningId,
                ratePerUnit: ratePerUnit,
                numberOfUnits: numberOfUnits,
                fixedAmount: fixedAmount,
                earningsRateId: earningsRateId,
                name: name
            )
        )
    }

    public func delete() async throws(Xero.Payroll.UK.Failure) {
        try await self.contract.employees.payTemplates.earnings.delete(employeeId: self.employeeId, payTemplateEarningId: self.payTemplateEarningId)
    }
}
