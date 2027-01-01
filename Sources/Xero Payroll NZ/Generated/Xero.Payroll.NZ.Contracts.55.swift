public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct SalaryAndWagesStep: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public func salaryAndWages(_ salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.Employee.SalaryAndWagesStep {
        .init(contract: contract, employeeId: employeeId, salaryAndWagesId: salaryAndWagesId)
    }
}

extension Xero.Payroll.NZ.Path.Employee.SalaryAndWagesStep {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWages {
        try await self.contract.employees.salaryAndWages.get(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId)
    }

    public func update(
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnitsPerWeek: Double,
        numberOfUnitsPerDay: Double,
        effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        annualSalary: Double,
        status: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.Status,
        paymentType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.PaymentType,
        salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ratePerUnit: Double? = nil,
        daysPerWeek: Double? = nil,
        workPatternType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update.WorkPatternType? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.update(
            employeeId: self.employeeId,
            salaryAndWagesId: self.salaryAndWagesId,
            XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Update(
                earningsRateId: earningsRateId,
                numberOfUnitsPerWeek: numberOfUnitsPerWeek,
                numberOfUnitsPerDay: numberOfUnitsPerDay,
                effectiveFrom: effectiveFrom,
                annualSalary: annualSalary,
                status: status,
                paymentType: paymentType,
                salaryAndWagesId: salaryAndWagesId,
                ratePerUnit: ratePerUnit,
                daysPerWeek: daysPerWeek,
                workPatternType: workPatternType
            )
        )
    }

    public func delete() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.delete(employeeId: self.employeeId, salaryAndWagesId: self.salaryAndWagesId)
    }
}
