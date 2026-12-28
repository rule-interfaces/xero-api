public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingCategory: Hashable, Sendable, JSON.Coded {
        @Named("TrackingCategoryID")
        public var trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("TrackingOptionID")
        public var trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Name")
        public var name: String?
        @Named("Option")
        public var option: String?
        @Named("Status")
        public var status: Xero.Accounting.TrackingCategory.Status?
        @Named("Options")
        public var options: [Xero.Accounting.TrackingOption]?

        public init(
            trackingCategoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackingOptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            option: String? = nil,
            status: Xero.Accounting.TrackingCategory.Status? = nil,
            options: [Xero.Accounting.TrackingOption]? = nil
        ) {
            self.trackingCategoryId = trackingCategoryId
            self.trackingOptionId = trackingOptionId
            self.name = name
            self.option = option
            self.status = status
            self.options = options
        }
    }
}

extension Xero.Accounting.TrackingCategory.Status {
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

extension Xero.Accounting.TrackingCategory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}
