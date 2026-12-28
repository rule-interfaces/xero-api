public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Account.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionAccount: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var `class`: Xero.Account.Data.TransactionAccount.Class
        public var type: String
        public var status: Xero.Account.Data.TransactionAccount.Status
        @Named("systemAccountCode")
        public var systemAccountCode: String
        public var code: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            class: Xero.Account.Data.TransactionAccount.Class,
            type: String,
            status: Xero.Account.Data.TransactionAccount.Status,
            systemAccountCode: String,
            code: String? = nil
        ) {
            self.id = id
            self.name = name
            self.`class` = `class`
            self.type = type
            self.status = status
            self.systemAccountCode = systemAccountCode
            self.code = code
        }
    }
}

extension Xero.Account.Data.TransactionAccount.Class {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASSET": .asset
            case "LIABILITY": .liability
            case "EQUITY": .equity
            case "REVENUE": .revenue
            case "EXPENSE": .expense
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asset: "ASSET"
        case .liability: "LIABILITY"
        case .equity: "EQUITY"
        case .revenue: "REVENUE"
        case .expense: "EXPENSE"
        case .other(let value): value
        }
    }
}

extension Xero.Account.Data.TransactionAccount.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "ARCHIVED": .archived
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .archived: "ARCHIVED"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Xero.Account.Data.TransactionAccount {
    public enum Class: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asset
        case liability
        case equity
        case revenue
        case expense
        case other(String)
    }
}

extension Xero.Account.Data.TransactionAccount {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}
