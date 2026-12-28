public import JSON
public import JSON_Macros

extension Xero.Finance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualJournalTotal: Hashable, Sendable, JSON.Coded {
        public var total: Double?

        public init(total: Double? = nil) {
            self.total = total
        }
    }
}
