public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct SalaryAndWagesStep: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public func salaryAndWages(_ salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.UK.Path.Employee.SalaryAndWagesStep {
        .init(contract: contract, employeeId: employeeId, salaryAndWagesId: salaryAndWagesId)
    }
}

extension Xero.Payroll.UK.Path.Employee.SalaryAndWagesStep {
    public func get() async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.SalaryAndWages {
        try await self.contract.employees.salaryAndWages.get(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId)
    }

    public func update(
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnitsPerWeek: Double,
        effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        annualSalary: Double,
        status: XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.Update.Status,
        paymentType: XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.Update.PaymentType,
        salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ratePerUnit: Double? = nil,
        numberOfUnitsPerDay: Double? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.update(
            employeeId: self.employeeId,
            salaryAndWagesId: self.salaryAndWagesId,
            XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.Update(
                earningsRateId: earningsRateId,
                numberOfUnitsPerWeek: numberOfUnitsPerWeek,
                effectiveFrom: effectiveFrom,
                annualSalary: annualSalary,
                status: status,
                paymentType: paymentType,
                salaryAndWagesId: salaryAndWagesId,
                ratePerUnit: ratePerUnit,
                numberOfUnitsPerDay: numberOfUnitsPerDay
            )
        )
    }

    public func delete() async throws(Xero.Payroll.UK.Failure) { try await self.contract.employees.salaryAndWages.delete(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId) }
}
