public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Xero_Payroll_NZ_Types

extension Xero.Payroll.NZ.Path {
    public struct PaySlip: Sendable {
        package let contract: XeroPayrollNZContracts.API
        package let paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Xero.Payroll.NZ.Path {
    public func paySlip(_ paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Xero.Payroll.NZ.Path.PaySlip { .init(contract: contract, paySlipId: paySlipId) }
}

extension Xero.Payroll.NZ.Path.PaySlip {
    public func get() async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaySlipObject { try await self.contract.paySlips.get(paySlipId: self.paySlipId) }

    public func update(
        paySlipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        payRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lastEdited: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        totalEarnings: Double? = nil,
        grossEarnings: Double? = nil,
        totalPay: Double? = nil,
        totalEmployerTaxes: Double? = nil,
        totalEmployeeTaxes: Double? = nil,
        totalDeductions: Double? = nil,
        totalReimbursements: Double? = nil,
        totalStatutoryDeductions: Double? = nil,
        totalSuperannuation: Double? = nil,
        bacsHash: String? = nil,
        paymentMethod: XeroPayrollNZContracts.API.PaySlips.Request.Update.PaymentMethod? = nil,
        earningsLines: [Xero.Payroll.NZ.EarningsLine]? = nil,
        leaveEarningsLines: [Xero.Payroll.NZ.LeaveEarningsLine]? = nil,
        timesheetEarningsLines: [Xero.Payroll.NZ.TimesheetEarningsLine]? = nil,
        deductionLines: [Xero.Payroll.NZ.DeductionLine]? = nil,
        reimbursementLines: [Xero.Payroll.NZ.ReimbursementLine]? = nil,
        leaveAccrualLines: [Xero.Payroll.NZ.LeaveAccrualLine]? = nil,
        superannuationLines: [Xero.Payroll.NZ.SuperannuationLine]? = nil,
        paymentLines: [Xero.Payroll.NZ.PaymentLine]? = nil,
        employeeTaxLines: [Xero.Payroll.NZ.TaxLine]? = nil,
        employerTaxLines: [Xero.Payroll.NZ.TaxLine]? = nil,
        statutoryDeductionLines: [Xero.Payroll.NZ.StatutoryDeductionLine]? = nil,
        taxSettings: Xero.Payroll.NZ.TaxSettings? = nil,
        grossEarningsHistory: Xero.Payroll.NZ.GrossEarningsHistory? = nil,
        idempotencyKey: String? = nil
    ) async throws(Xero.Payroll.NZ.Failure) -> Xero.Payroll.NZ.PaySlipObject {
        try await self.contract.paySlips.update(
            paySlipId: self.paySlipId,
            XeroPayrollNZContracts.API.PaySlips.Request.UpdateHeaders(idempotencyKey: idempotencyKey),
            XeroPayrollNZContracts.API.PaySlips.Request.Update(
                paySlipId: paySlipId,
                employeeId: employeeId,
                payRunId: payRunId,
                lastEdited: lastEdited,
                firstName: firstName,
                lastName: lastName,
                totalEarnings: totalEarnings,
                grossEarnings: grossEarnings,
                totalPay: totalPay,
                totalEmployerTaxes: totalEmployerTaxes,
                totalEmployeeTaxes: totalEmployeeTaxes,
                totalDeductions: totalDeductions,
                totalReimbursements: totalReimbursements,
                totalStatutoryDeductions: totalStatutoryDeductions,
                totalSuperannuation: totalSuperannuation,
                bacsHash: bacsHash,
                paymentMethod: paymentMethod,
                earningsLines: earningsLines,
                leaveEarningsLines: leaveEarningsLines,
                timesheetEarningsLines: timesheetEarningsLines,
                deductionLines: deductionLines,
                reimbursementLines: reimbursementLines,
                leaveAccrualLines: leaveAccrualLines,
                superannuationLines: superannuationLines,
                paymentLines: paymentLines,
                employeeTaxLines: employeeTaxLines,
                employerTaxLines: employerTaxLines,
                statutoryDeductionLines: statutoryDeductionLines,
                taxSettings: taxSettings,
                grossEarningsHistory: grossEarningsHistory
            )
        )
    }
}
