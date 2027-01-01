public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_UK_Types

extension Xero.Payroll.UK.Path.Employee {
    public struct SalaryAndWages: Sendable {
        package let contract: XeroPayrollUKContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.UK.Path.Employee {
    public var salaryAndWages: Xero.Payroll.UK.Path.Employee.SalaryAndWages { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.UK.Path.Employee.SalaryAndWages {
    public func list(page: Int64? = nil) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.SalaryAndWages {
        try await self.contract.employees.salaryAndWages.list(employeeId: self.employeeId, XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.ListQuery(page: page))
    }

    public func create(
        earningsRateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        numberOfUnitsPerWeek: Double,
        effectiveFrom: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        annualSalary: Double,
        status: XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.Create.Status,
        paymentType: XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.Create.PaymentType,
        salaryAndWagesId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ratePerUnit: Double? = nil,
        numberOfUnitsPerDay: Double? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.UK.Failure) -> Xero.Payroll.UK.SalaryAndWageObject {
        try await self.contract.employees.salaryAndWages.create(
            employeeId: self.employeeId,
            XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollUKContracts.API.Employees.SalaryAndWages.Request.Create(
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
}
