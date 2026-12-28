import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportSummaryOrganisation: Hashable, Sendable, JSON.Coded {
        @Named("Present")
        public var present: Bool?

        public init(present: Bool? = nil) {
            self.present = present
        }
    }
}
