import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organisations: Hashable, Sendable, JSON.Coded {
        @Named("Organisations")
        public var organisations: [Xero.Accounting.Organisation]?

        public init(organisations: [Xero.Accounting.Organisation]? = nil) {
            self.organisations = organisations
        }
    }
}
