import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HomeAddress: Hashable, Sendable, JSON.Coded {
        @Named("AddressLine1")
        public var addressLine1: String
        @Named("AddressLine2")
        public var addressLine2: String?
        @Named("City")
        public var city: String?
        @Named("Region")
        public var region: Xero.Payroll.AU.HomeAddress.Region?
        @Named("PostalCode")
        public var postalCode: String?
        @Named("Country")
        public var country: String?

        public init(addressLine1: String, addressLine2: String? = nil, city: String? = nil, region: Xero.Payroll.AU.HomeAddress.Region? = nil, postalCode: String? = nil, country: String? = nil) {
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.city = city
            self.region = region
            self.postalCode = postalCode
            self.country = country
        }
    }
}

extension Xero.Payroll.AU.HomeAddress.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACT": .act
            case "NSW": .nsw
            case "NT": .nt
            case "QLD": .qld
            case "SA": .sa
            case "TAS": .tas
            case "VIC": .vic
            case "WA": .wa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .act: "ACT"
        case .nsw: "NSW"
        case .nt: "NT"
        case .qld: "QLD"
        case .sa: "SA"
        case .tas: "TAS"
        case .vic: "VIC"
        case .wa: "WA"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.HomeAddress {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case act
        case nsw
        case nt
        case qld
        case sa
        case tas
        case vic
        case wa
        case other(String)
    }
}
