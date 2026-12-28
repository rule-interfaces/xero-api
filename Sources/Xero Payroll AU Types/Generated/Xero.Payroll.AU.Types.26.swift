import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayTemplate: Hashable, Sendable, JSON.Coded {
        @Named("EarningsLines")
        public var earningsLines: [Xero.Payroll.AU.EarningsLine]?
        @Named("DeductionLines")
        public var deductionLines: [Xero.Payroll.AU.DeductionLine]?
        @Named("SuperLines")
        public var superLines: [Xero.Payroll.AU.SuperLine]?
        @Named("ReimbursementLines")
        public var reimbursementLines: [Xero.Payroll.AU.ReimbursementLine]?
        @Named("LeaveLines")
        public var leaveLines: [Xero.Payroll.AU.LeaveLine]?

        public init(
            earningsLines: [Xero.Payroll.AU.EarningsLine]? = nil,
            deductionLines: [Xero.Payroll.AU.DeductionLine]? = nil,
            superLines: [Xero.Payroll.AU.SuperLine]? = nil,
            reimbursementLines: [Xero.Payroll.AU.ReimbursementLine]? = nil,
            leaveLines: [Xero.Payroll.AU.LeaveLine]? = nil
        ) {
            self.earningsLines = earningsLines
            self.deductionLines = deductionLines
            self.superLines = superLines
            self.reimbursementLines = reimbursementLines
            self.leaveLines = leaveLines
        }
    }
}
