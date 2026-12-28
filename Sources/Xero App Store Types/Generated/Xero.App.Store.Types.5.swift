public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.App.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionItem: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var price: Xero.App.Store.Price
        public var product: Xero.App.Store.Product
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Xero.App.Store.SubscriptionItem.Status
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var quantity: Int64?
        @Named("testMode")
        public var testMode: Bool?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            price: Xero.App.Store.Price,
            product: Xero.App.Store.Product,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Xero.App.Store.SubscriptionItem.Status,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            quantity: Int64? = nil,
            testMode: Bool? = nil
        ) {
            self.id = id
            self.price = price
            self.product = product
            self.startDate = startDate
            self.status = status
            self.endDate = endDate
            self.quantity = quantity
            self.testMode = testMode
        }
    }
}

extension Xero.App.Store.SubscriptionItem.Status {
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

extension Xero.App.Store.SubscriptionItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case pendingActivation
        case other(String)
    }
}
