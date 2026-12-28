import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryRecords: Hashable, Sendable, JSON.Coded {
        @Named("HistoryRecords")
        public var historyRecords: [Xero.Accounting.HistoryRecord]?

        public init(historyRecords: [Xero.Accounting.HistoryRecord]? = nil) {
            self.historyRecords = historyRecords
        }
    }
}
