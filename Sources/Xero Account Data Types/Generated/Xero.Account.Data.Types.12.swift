public import JSON
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineTaxRate: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var name: String?
        public var percentage: Double?

        public init(code: String? = nil, name: String? = nil, percentage: Double? = nil) {
            self.code = code
            self.name = name
            self.percentage = percentage
        }
    }
}
