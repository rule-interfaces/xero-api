import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressForOrganisation: Hashable, Sendable, JSON.Coded {
        @Named("AddressType")
        public var addressType: Xero.Accounting.AddressForOrganisation.AddressType?
        @Named("AddressLine1")
        public var addressLine1: String?
        @Named("AddressLine2")
        public var addressLine2: String?
        @Named("AddressLine3")
        public var addressLine3: String?
        @Named("AddressLine4")
        public var addressLine4: String?
        @Named("City")
        public var city: String?
        @Named("Region")
        public var region: String?
        @Named("PostalCode")
        public var postalCode: String?
        @Named("Country")
        public var country: String?
        @Named("AttentionTo")
        public var attentionTo: String?

        public init(
            addressType: Xero.Accounting.AddressForOrganisation.AddressType? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            addressLine4: String? = nil,
            city: String? = nil,
            region: String? = nil,
            postalCode: String? = nil,
            country: String? = nil,
            attentionTo: String? = nil
        ) {
            self.addressType = addressType
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.addressLine4 = addressLine4
            self.city = city
            self.region = region
            self.postalCode = postalCode
            self.country = country
            self.attentionTo = attentionTo
        }
    }
}

extension Xero.Accounting.AddressForOrganisation.AddressType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POBOX": .pobox
            case "STREET": .street
            case "DELIVERY": .delivery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pobox: "POBOX"
        case .street: "STREET"
        case .delivery: "DELIVERY"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.AddressForOrganisation {
    public enum AddressType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pobox
        case street
        case delivery
        case other(String)
    }
}
