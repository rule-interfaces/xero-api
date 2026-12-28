import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmployeeStatutoryLeavesSummaries: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("statutoryLeaves")
        public var statutoryLeaves: [Xero.Payroll.UK.EmployeeStatutoryLeaveSummary]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, statutoryLeaves: [Xero.Payroll.UK.EmployeeStatutoryLeaveSummary]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.statutoryLeaves = statutoryLeaves
        }
    }
}
