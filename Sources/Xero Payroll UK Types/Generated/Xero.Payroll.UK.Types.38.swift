public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReimbursementObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        public var reimbursement: Xero.Payroll.UK.Reimbursement?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, reimbursement: Xero.Payroll.UK.Reimbursement? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.reimbursement = reimbursement
        }
    }
}
