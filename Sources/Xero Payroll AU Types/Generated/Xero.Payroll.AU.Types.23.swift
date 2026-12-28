import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimesheetObject: Hashable, Sendable, JSON.Coded {
        @Named("Timesheet")
        public var timesheet: Xero.Payroll.AU.Timesheet?

        public init(timesheet: Xero.Payroll.AU.Timesheet? = nil) {
            self.timesheet = timesheet
        }
    }
}
