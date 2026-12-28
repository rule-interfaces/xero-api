import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timesheets: Hashable, Sendable, JSON.Coded {
        @Named("Timesheets")
        public var timesheets: [Xero.Payroll.AU.Timesheet]?

        public init(timesheets: [Xero.Payroll.AU.Timesheet]? = nil) {
            self.timesheets = timesheets
        }
    }
}
