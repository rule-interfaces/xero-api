import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Journals: Hashable, Sendable, JSON.Coded {
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Journals")
        public var journals: [Xero.Accounting.Journal]?

        public init(warnings: [Xero.Accounting.ValidationError]? = nil, journals: [Xero.Accounting.Journal]? = nil) {
            self.warnings = warnings
            self.journals = journals
        }
    }
}
