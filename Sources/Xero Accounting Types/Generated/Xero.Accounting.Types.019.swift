import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactGroups: Hashable, Sendable, JSON.Coded {
        @Named("ContactGroups")
        public var contactGroups: [Xero.Accounting.ContactGroup]?

        public init(contactGroups: [Xero.Accounting.ContactGroup]? = nil) {
            self.contactGroups = contactGroups
        }
    }
}
