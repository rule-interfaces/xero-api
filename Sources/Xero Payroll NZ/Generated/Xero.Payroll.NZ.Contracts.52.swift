public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct SalaryAndWages: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var salaryAndWages: Xero.Payroll.NZ.Path.Employee.SalaryAndWages { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.SalaryAndWages {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWages {
        try await self.contract.employees.salaryAndWages.list(employeeId: self.employeeId, XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.ListQuery(page: page))
    }

    public func create(
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnitsPerWeek: Double,
        numberOfUnitsPerDay: Double,
        effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        annualSalary: Double,
        status: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.Status,
        paymentType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.PaymentType,
        salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ratePerUnit: Double? = nil,
        daysPerWeek: Double? = nil,
        workPatternType: XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create.WorkPatternType? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.create(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.SalaryAndWages.Request.Create(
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
}
