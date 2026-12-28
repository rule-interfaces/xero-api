import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingCategories: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.UK.Pagination?
        public var problem: Xero.Payroll.UK.Problem?
        @Named("trackingCategories")
        public var trackingCategories: Xero.Payroll.UK.TrackingCategory?

        public init(pagination: Xero.Payroll.UK.Pagination? = nil, problem: Xero.Payroll.UK.Problem? = nil, trackingCategories: Xero.Payroll.UK.TrackingCategory? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.trackingCategories = trackingCategories
        }
    }
}
