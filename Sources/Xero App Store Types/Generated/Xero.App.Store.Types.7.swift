public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.App.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        @Named("seatUnit")
        public var seatUnit: String?
        public var type: Xero.App.Store.Product.TypeValue?
        @Named("usageUnit")
        public var usageUnit: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil, seatUnit: String? = nil, type: Xero.App.Store.Product.TypeValue? = nil, usageUnit: String? = nil) {
            self.id = id
            self.name = name
            self.seatUnit = seatUnit
            self.type = type
            self.usageUnit = usageUnit
        }
    }
}

extension Xero.App.Store.Product.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED": .fixed
            case "PER_SEAT": .perSeat
            case "METERED": .metered
            case "SIMPLE": .simple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "FIXED"
        case .perSeat: "PER_SEAT"
        case .metered: "METERED"
        case .simple: "SIMPLE"
        case .other(let value): value
        }
    }
}

extension Xero.App.Store.Product {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case perSeat
        case metered
        case simple
        case other(String)
    }
}
