public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementBalanceResponse: Hashable, Sendable, JSON.Coded {
        public var value: Double?
        public var type: String?

        public init(value: Double? = nil, type: String? = nil) {
            self.value = value
            self.type = type
        }
    }
}
