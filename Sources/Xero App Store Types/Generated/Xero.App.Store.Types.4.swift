public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.App.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var status: Xero.App.Store.Plan.Status
        @Named("subscriptionItems")
        public var subscriptionItems: [Xero.App.Store.SubscriptionItem]

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, status: Xero.App.Store.Plan.Status, subscriptionItems: [Xero.App.Store.SubscriptionItem]) {
            self.id = id
            self.name = name
            self.status = status
            self.subscriptionItems = subscriptionItems
        }
    }
}

extension Xero.App.Store.Plan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "CANCELED": .canceled
            case "PENDING_ACTIVATION": .pendingActivation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .canceled: "CANCELED"
        case .pendingActivation: "PENDING_ACTIVATION"
        case .other(let value): value
        }
    }
}

extension Xero.App.Store.Plan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case pendingActivation
        case other(String)
    }
}
