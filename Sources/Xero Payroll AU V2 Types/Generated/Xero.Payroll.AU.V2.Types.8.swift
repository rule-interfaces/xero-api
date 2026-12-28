public import JSON
public import JSON_Macros

extension Xero.Payroll.AU.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvalidField: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var reason: String?

        public init(name: String? = nil, reason: String? = nil) {
            self.name = name
            self.reason = reason
        }
    }
}
