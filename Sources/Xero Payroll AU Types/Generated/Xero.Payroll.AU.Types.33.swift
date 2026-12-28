import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayItem: Hashable, Sendable, JSON.Coded {
        @Named("EarningsRates")
        public var earningsRates: [Xero.Payroll.AU.EarningsRate]?
        @Named("DeductionTypes")
        public var deductionTypes: [Xero.Payroll.AU.DeductionType]?
        @Named("LeaveTypes")
        public var leaveTypes: [Xero.Payroll.AU.LeaveType]?
        @Named("ReimbursementTypes")
        public var reimbursementTypes: [Xero.Payroll.AU.ReimbursementType]?

        public init(
            earningsRates: [Xero.Payroll.AU.EarningsRate]? = nil,
            deductionTypes: [Xero.Payroll.AU.DeductionType]? = nil,
            leaveTypes: [Xero.Payroll.AU.LeaveType]? = nil,
            reimbursementTypes: [Xero.Payroll.AU.ReimbursementType]? = nil
        ) {
            self.earningsRates = earningsRates
            self.deductionTypes = deductionTypes
            self.leaveTypes = leaveTypes
            self.reimbursementTypes = reimbursementTypes
        }
    }
}
