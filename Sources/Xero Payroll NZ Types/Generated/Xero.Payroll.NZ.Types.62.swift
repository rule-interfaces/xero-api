import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingCategories: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Payroll.NZ.Pagination?
        public var problem: Xero.Payroll.NZ.Problem?
        @Named("trackingCategories")
        public var trackingCategories: Xero.Payroll.NZ.TrackingCategory?

        public init(pagination: Xero.Payroll.NZ.Pagination? = nil, problem: Xero.Payroll.NZ.Problem? = nil, trackingCategories: Xero.Payroll.NZ.TrackingCategory? = nil) {
            self.pagination = pagination
            self.problem = problem
            self.trackingCategories = trackingCategories
        }
    }
}
