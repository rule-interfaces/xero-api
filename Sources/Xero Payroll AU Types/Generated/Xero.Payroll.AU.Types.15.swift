import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayslipLines: Hashable, Sendable, JSON.Coded {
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

        public init(
            earningsLines: [Xero.Payroll.AU.EarningsLine]? = nil,
            leaveEarningsLines: [Xero.Payroll.AU.LeaveEarningsLine]? = nil,
            timesheetEarningsLines: [Xero.Payroll.AU.EarningsLine]? = nil,
            deductionLines: [Xero.Payroll.AU.DeductionLine]? = nil,
            leaveAccrualLines: [Xero.Payroll.AU.LeaveAccrualLine]? = nil,
            reimbursementLines: [Xero.Payroll.AU.ReimbursementLine]? = nil,
            superannuationLines: [Xero.Payroll.AU.SuperannuationLine]? = nil,
            taxLines: [Xero.Payroll.AU.TaxLine]? = nil
        ) {
            self.earningsLines = earningsLines
            self.leaveEarningsLines = leaveEarningsLines
            self.timesheetEarningsLines = timesheetEarningsLines
            self.deductionLines = deductionLines
            self.leaveAccrualLines = leaveAccrualLines
            self.reimbursementLines = reimbursementLines
            self.superannuationLines = superannuationLines
            self.taxLines = taxLines
        }
    }
}
