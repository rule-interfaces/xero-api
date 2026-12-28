public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payslip: Hashable, Sendable, JSON.Coded {
        @Named("EmployeeID")
        public var employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("PayslipID")
        public var payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("FirstName")
        public var firstName: String?
        @Named("LastName")
        public var lastName: String?
        @Named("Wages")
        public var wages: Double?
        @Named("Deductions")
        public var deductions: Double?
        @Named("Tax")
        public var tax: Double?
        @Named("Super")
        public var `super`: Double?
        @Named("Reimbursements")
        public var reimbursements: Double?
        @Named("NetPay")
        public var netPay: Double?
        @Named("EarningsLines")
        public var earningsLines: [Xero.Payroll.AU.EarningsLine]?
        @Named("LeaveEarningsLines")
        public var leaveEarningsLines: [Xero.Payroll.AU.LeaveEarningsLine]?
        @Named("TimesheetEarningsLines")
        public var timesheetEarningsLines: [Xero.Payroll.AU.EarningsLine]?
        @Named("DeductionLines")
        public var deductionLines: [Xero.Payroll.AU.DeductionLine]?
        @Named("LeaveAccrualLines")
        public var leaveAccrualLines: [Xero.Payroll.AU.LeaveAccrualLine]?
        @Named("ReimbursementLines")
        public var reimbursementLines: [Xero.Payroll.AU.ReimbursementLine]?
        @Named("SuperannuationLines")
        public var superannuationLines: [Xero.Payroll.AU.SuperannuationLine]?
        @Named("TaxLines")
        public var taxLines: [Xero.Payroll.AU.TaxLine]?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?

        public init(
            employeeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            payslipId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            wages: Double? = nil,
            deductions: Double? = nil,
            tax: Double? = nil,
            super: Double? = nil,
            reimbursements: Double? = nil,
            netPay: Double? = nil,
            earningsLines: [Xero.Payroll.AU.EarningsLine]? = nil,
            leaveEarningsLines: [Xero.Payroll.AU.LeaveEarningsLine]? = nil,
            timesheetEarningsLines: [Xero.Payroll.AU.EarningsLine]? = nil,
            deductionLines: [Xero.Payroll.AU.DeductionLine]? = nil,
            leaveAccrualLines: [Xero.Payroll.AU.LeaveAccrualLine]? = nil,
            reimbursementLines: [Xero.Payroll.AU.ReimbursementLine]? = nil,
            superannuationLines: [Xero.Payroll.AU.SuperannuationLine]? = nil,
            taxLines: [Xero.Payroll.AU.TaxLine]? = nil,
            updatedDateUtc: String? = nil
        ) {
            self.employeeId = employeeId
            self.payslipId = payslipId
            self.firstName = firstName
            self.lastName = lastName
            self.wages = wages
            self.deductions = deductions
            self.tax = tax
            self.`super` = `super`
            self.reimbursements = reimbursements
            self.netPay = netPay
            self.earningsLines = earningsLines
            self.leaveEarningsLines = leaveEarningsLines
            self.timesheetEarningsLines = timesheetEarningsLines
            self.deductionLines = deductionLines
            self.leaveAccrualLines = leaveAccrualLines
            self.reimbursementLines = reimbursementLines
            self.superannuationLines = superannuationLines
            self.taxLines = taxLines
            self.updatedDateUtc = updatedDateUtc
        }
    }
}
