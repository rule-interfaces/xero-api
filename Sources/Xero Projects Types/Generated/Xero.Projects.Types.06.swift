public import JSON
public import JSON_Macros

extension Xero.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Projects.Pagination?
        public var items: [Xero.Projects.Project]?

        public init(pagination: Xero.Projects.Pagination? = nil, items: [Xero.Projects.Project]? = nil) {
            self.pagination = pagination
            self.items = items
        }
    }
}
