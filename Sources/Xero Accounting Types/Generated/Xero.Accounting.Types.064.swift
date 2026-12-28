public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingOption: Hashable, Sendable, JSON.Coded {
        @Named("TrackingOptionID")
        public var trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("Status")
        public var status: Xero.Accounting.TrackingOption.Status?
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            status: Xero.Accounting.TrackingOption.Status? = nil,
            trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.trackingOptionId = trackingOptionId
            self.name = name
            self.status = status
            self.trackingCategoryId = trackingCategoryId
        }
    }
}

extension Xero.Accounting.TrackingOption.Status {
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

extension Xero.Accounting.TrackingOption {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}
