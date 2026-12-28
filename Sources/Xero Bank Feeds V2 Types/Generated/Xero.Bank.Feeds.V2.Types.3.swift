import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Bank.Feeds.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewAccountFeedConnection: Hashable, Sendable, JSON.Coded {
        @Named("accountToken")
        public var accountToken: String
        @Named("accountType")
        public var accountType: Xero.Bank.Feeds.V2.NewAccountFeedConnection.AccountType
        @Named("accountNumber")
        public var accountNumber: String
        @Named("accountName")
        public var accountName: String
        public var currency: String
        public var country: String?

        public init(accountToken: String, accountType: Xero.Bank.Feeds.V2.NewAccountFeedConnection.AccountType, accountNumber: String, accountName: String, currency: String, country: String? = nil) {
            self.accountToken = accountToken
            self.accountType = accountType
            self.accountNumber = accountNumber
            self.accountName = accountName
            self.currency = currency
            self.country = country
        }
    }
}

extension Xero.Bank.Feeds.V2.NewAccountFeedConnection.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK": .bank
            case "CREDITCARD": .creditcard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "BANK"
        case .creditcard: "CREDITCARD"
        case .other(let value): value
        }
    }
}

extension Xero.Bank.Feeds.V2.NewAccountFeedConnection {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case creditcard
        case other(String)
    }
}
