import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.App.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageRecordsList: Hashable, Sendable, JSON.Coded {
        @Named("usageRecords")
        public var usageRecords: [Xero.App.Store.UsageRecord]

        public init(usageRecords: [Xero.App.Store.UsageRecord]) {
            self.usageRecords = usageRecords
        }
    }
}
