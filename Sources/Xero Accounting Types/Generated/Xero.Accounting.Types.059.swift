import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportSummaryObject: Hashable, Sendable, JSON.Coded {
        @Named("ImportSummary")
        public var importSummary: Xero.Accounting.ImportSummary?

        public init(importSummary: Xero.Accounting.ImportSummary? = nil) {
            self.importSummary = importSummary
        }
    }
}
