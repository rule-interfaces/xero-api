import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayrollCalendars: Hashable, Sendable, JSON.Coded {
        @Named("PayrollCalendars")
        public var payrollCalendars: [Xero.Payroll.AU.PayrollCalendar]?

        public init(payrollCalendars: [Xero.Payroll.AU.PayrollCalendar]? = nil) {
            self.payrollCalendars = payrollCalendars
        }
    }
}
