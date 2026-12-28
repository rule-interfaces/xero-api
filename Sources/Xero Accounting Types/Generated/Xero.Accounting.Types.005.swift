import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryRecord: Hashable, Sendable, JSON.Coded {
        @Named("Details")
        public var details: String?
        @Named("Changes")
        public var changes: String?
        @Named("User")
        public var user: String?
        @Named("DateUTC")
        public var dateUtc: String?

        public init(details: String? = nil, changes: String? = nil, user: String? = nil, dateUtc: String? = nil) {
            self.details = details
            self.changes = changes
            self.user = user
            self.dateUtc = dateUtc
        }
    }
}
