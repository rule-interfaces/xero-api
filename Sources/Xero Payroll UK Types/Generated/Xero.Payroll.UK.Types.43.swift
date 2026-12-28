import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayRunCalendars: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("payRunCalendars")
        public var payRunCalendars: [Xero.Payroll.UK.PayRunCalendar]?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, payRunCalendars: [Xero.Payroll.UK.PayRunCalendar]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.payRunCalendars = payRunCalendars
        }
    }
}
