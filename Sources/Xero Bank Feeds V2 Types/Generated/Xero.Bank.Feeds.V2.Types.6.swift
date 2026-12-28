public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Bank.Feeds.V2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedConnection: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("accountToken")
        public var accountToken: String?
        @Named("accountType")
        public var accountType: Xero.Bank.Feeds.V2.FeedConnection.AccountType?
        @Named("accountNumber")
        public var accountNumber: String?
        @Named("accountName")
        public var accountName: String?
        @Named("accountId")
        public var accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var currency: String?
        public var country: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            accountToken: String? = nil,
            accountType: Xero.Bank.Feeds.V2.FeedConnection.AccountType? = nil,
            accountNumber: String? = nil,
            accountName: String? = nil,
            accountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currency: String? = nil,
            country: String? = nil
        ) {
            self.id = id
            self.accountToken = accountToken
            self.accountType = accountType
            self.accountNumber = accountNumber
            self.accountName = accountName
            self.accountId = accountId
            self.currency = currency
            self.country = country
        }
    }
}

extension Xero.Bank.Feeds.V2.FeedConnection.AccountType {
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

extension Xero.Bank.Feeds.V2.FeedConnection {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case creditcard
        case other(String)
    }
}
