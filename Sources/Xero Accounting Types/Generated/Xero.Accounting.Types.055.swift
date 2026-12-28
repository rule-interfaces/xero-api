import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reports: Hashable, Sendable, JSON.Coded {
        @Named("Reports")
        public var reports: [Xero.Accounting.Report]?

        public init(reports: [Xero.Accounting.Report]? = nil) {
            self.reports = reports
        }
    }
}
