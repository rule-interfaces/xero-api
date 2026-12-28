import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Status")
        public var status: Xero.Accounting.Action.Status?

        public init(name: String? = nil, status: Xero.Accounting.Action.Status? = nil) {
            self.name = name
            self.status = status
        }
    }
}

extension Xero.Accounting.Action.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOWED": .allowed
            case "NOT-ALLOWED": .notAllowed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowed: "ALLOWED"
        case .notAllowed: "NOT-ALLOWED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Action {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowed
        case notAllowed
        case other(String)
    }
}
