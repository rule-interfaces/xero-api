public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reimbursements: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        public var reimbursements: [Xero.Payroll.NZ.Reimbursement]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, reimbursements: [Xero.Payroll.NZ.Reimbursement]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.reimbursements = reimbursements
        }
    }
}
