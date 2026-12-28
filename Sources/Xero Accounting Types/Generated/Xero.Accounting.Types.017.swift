import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contacts: Hashable, Sendable, JSON.Coded {
        public var pagination: Xero.Accounting.Pagination?
        @Named("Warnings")
        public var warnings: [Xero.Accounting.ValidationError]?
        @Named("Contacts")
        public var contacts: [Xero.Accounting.Contact]?

        public init(pagination: Xero.Accounting.Pagination? = nil, warnings: [Xero.Accounting.ValidationError]? = nil, contacts: [Xero.Accounting.Contact]? = nil) {
            self.pagination = pagination
            self.warnings = warnings
            self.contacts = contacts
        }
    }
}
