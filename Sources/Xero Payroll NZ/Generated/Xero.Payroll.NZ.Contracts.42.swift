public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path.Employee {
    public struct Tax: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path.Employee {
    public var tax: Xero.Payroll.NZ.Path.Employee.Tax { .init(contract: contract, employeeId: employeeId) }
}

extension Xero.Payroll.NZ.Path.Employee.Tax {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeTaxObject { try await self.contract.employees.tax.get(employeeId: self.employeeId) }

    public func update(
        irdNumber: String? = nil,
        taxCode: XeroPayrollNZContracts.API.Employees.Tax.Request.Update.TaxCode? = nil,
        specialTaxRatePercentage: Double? = nil,
        hasSpecialStudentLoanRate: Bool? = nil,
        specialStudentLoanRatePercentage: Double? = nil,
        isEligibleForKiwiSaver: Bool? = nil,
        esctRatePercentage: Double? = nil,
        kiwiSaverContributions: XeroPayrollNZContracts.API.Employees.Tax.Request.Update.KiwiSaverContributions? = nil,
        kiwiSaverStatus: XeroPayrollNZContracts.API.Employees.Tax.Request.Update.KiwiSaverStatus? = nil,
        kiwiSaverEmployeeContributionRatePercentage: Double? = nil,
        kiwiSaverEmployerContributionRatePercentage: Double? = nil,
        kiwiSaverEmployerSalarySacrificeContributionRatePercentage: Double? = nil,
        kiwiSaverOptOutDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        kiwiSaverContributionHolidayEndDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        hasStudentLoanBalance: Bool? = nil,
        studentLoanBalance: Double? = nil,
        studentLoanAsAt: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        registeredForGst: Bool? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.EmployeeTaxObject {
        try await self.contract.employees.tax.update(
            employeeId: self.employeeId,
            XeroPayrollNZContracts.API.Employees.Tax.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.Employees.Tax.Request.Update(
                irdNumber: irdNumber,
                taxCode: taxCode,
                specialTaxRatePercentage: specialTaxRatePercentage,
                hasSpecialStudentLoanRate: hasSpecialStudentLoanRate,
                specialStudentLoanRatePercentage: specialStudentLoanRatePercentage,
                isEligibleForKiwiSaver: isEligibleForKiwiSaver,
                esctRatePercentage: esctRatePercentage,
                kiwiSaverContributions: kiwiSaverContributions,
                kiwiSaverStatus: kiwiSaverStatus,
                kiwiSaverEmployeeContributionRatePercentage: kiwiSaverEmployeeContributionRatePercentage,
                kiwiSaverEmployerContributionRatePercentage: kiwiSaverEmployerContributionRatePercentage,
                kiwiSaverEmployerSalarySacrificeContributionRatePercentage: kiwiSaverEmployerSalarySacrificeContributionRatePercentage,
                kiwiSaverOptOutDate: kiwiSaverOptOutDate,
                kiwiSaverContributionHolidayEndDate: kiwiSaverContributionHolidayEndDate,
                hasStudentLoanBalance: hasStudentLoanBalance,
                studentLoanBalance: studentLoanBalance,
                studentLoanAsAt: studentLoanAsAt,
                registeredForGst: registeredForGst
            )
        )
    }
}
