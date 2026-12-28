public import IETF_RFC_9110

extension Xero {
    @frozen public struct Tenant: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Xero.Tenant: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Xero.Tenant: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Xero.Tenant {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Xero-Tenant-Id") }
}
