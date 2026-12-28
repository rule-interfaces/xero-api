import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        @Named("Attachments")
        public var attachments: [Xero.Accounting.Attachment]?

        public init(attachments: [Xero.Accounting.Attachment]? = nil) {
            self.attachments = attachments
        }
    }
}

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accounts: Hashable, Sendable, JSON.Coded {
        @Named("Accounts")
        public var accounts: [Xero.Accounting.Account]?

        public init(accounts: [Xero.Accounting.Account]? = nil) {
            self.accounts = accounts
        }
    }
}
