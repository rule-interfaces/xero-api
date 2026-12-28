import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualJournals: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("ManualJournals")
        public var manualJournals: [Xero.Accounting.ManualJournal]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, manualJournals: [Xero.Accounting.ManualJournal]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.manualJournals = manualJournals
        }
    }
}
