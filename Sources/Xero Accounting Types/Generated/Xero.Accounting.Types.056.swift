import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportWithRows: Hashable, Sendable, JSON.Coded {
        @Named("Reports")
        public var reports: [Xero.Accounting.ReportWithRow]?

        public init(reports: [Xero.Accounting.ReportWithRow]? = nil) {
            self.reports = reports
        }
    }
}
