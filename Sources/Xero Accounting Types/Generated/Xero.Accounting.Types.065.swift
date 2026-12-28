import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        @Named("Users")
        public var users: [Xero.Accounting.User]?

        public init(users: [Xero.Accounting.User]? = nil) {
            self.users = users
        }
    }
}
