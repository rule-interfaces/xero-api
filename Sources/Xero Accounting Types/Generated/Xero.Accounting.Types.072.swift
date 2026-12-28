import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactPerson: Hashable, Sendable, JSON.Coded {
        @Named("FirstName")
        public var firstName: String?
        @Named("LastName")
        public var lastName: String?
        @Named("EmailAddress")
        public var emailAddress: String?
        @Named("IncludeInEmails")
        public var includeInEmails: Bool?

        public init(firstName: String? = nil, lastName: String? = nil, emailAddress: String? = nil, includeInEmails: Bool? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.emailAddress = emailAddress
            self.includeInEmails = includeInEmails
        }
    }
}
