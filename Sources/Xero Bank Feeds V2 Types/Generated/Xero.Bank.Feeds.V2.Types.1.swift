public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Bank.Feeds.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExistingAccountFeedConnection: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("accountToken")
        public var accountToken: String
        @Named("accountType")
        public var accountType: Xero.Bank.Feeds.V2.ExistingAccountFeedConnection.AccountType
        public var currency: String
        public var country: String?
        @Named("accountNumber")
        public var accountNumber: String?
        @Named("accountName")
        public var accountName: String?

        public init(
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            accountToken: String,
            accountType: Xero.Bank.Feeds.V2.ExistingAccountFeedConnection.AccountType,
            currency: String,
            country: String? = nil,
            accountNumber: String? = nil,
            accountName: String? = nil
        ) {
            self.accountId = accountId
            self.accountToken = accountToken
            self.accountType = accountType
            self.currency = currency
            self.country = country
            self.accountNumber = accountNumber
            self.accountName = accountName
        }
    }
}

extension Xero.Bank.Feeds.V2.ExistingAccountFeedConnection.AccountType {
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

extension Xero.Bank.Feeds.V2.ExistingAccountFeedConnection {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case creditcard
        case other(String)
    }
}
