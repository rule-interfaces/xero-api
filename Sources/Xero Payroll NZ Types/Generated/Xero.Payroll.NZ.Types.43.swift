import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayRunCalendars: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("payRunCalendars")
        public var payRunCalendars: [Xero.Payroll.NZ.PayRunCalendar]?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, payRunCalendars: [Xero.Payroll.NZ.PayRunCalendar]? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.payRunCalendars = payRunCalendars
        }
    }
}
