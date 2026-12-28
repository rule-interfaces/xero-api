import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetLineObject: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.AU.V2.Pagination?
        public var problem: Xero.Payroll.AU.V2.Problem?
        @Named("timesheetLine")
        public var timesheetLine: Xero.Payroll.AU.V2.TimesheetLine?

        public init(pagination: Xero.Payroll.AU.V2.Pagination? = nil, problem: Xero.Payroll.AU.V2.Problem? = nil, timesheetLine: Xero.Payroll.AU.V2.TimesheetLine? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.timesheetLine = timesheetLine
        }
    }
}
