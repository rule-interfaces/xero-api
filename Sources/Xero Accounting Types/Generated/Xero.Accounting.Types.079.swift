import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceAddress: Hashable, Sendable, JSON.Coded {
        @Named("InvoiceAddressType")
        public var invoiceAddressType: Xero.Accounting.InvoiceAddress.InvoiceAddressType?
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

        public init(
            invoiceAddressType: Xero.Accounting.InvoiceAddress.InvoiceAddressType? = nil,
            addressLine1: String? = nil,
            addressLine2: String? = nil,
            addressLine3: String? = nil,
            addressLine4: String? = nil,
            city: String? = nil,
            region: String? = nil,
            postalCode: String? = nil,
            country: String? = nil
        ) {
            self.invoiceAddressType = invoiceAddressType
            self.addressLine1 = addressLine1
            self.addressLine2 = addressLine2
            self.addressLine3 = addressLine3
            self.addressLine4 = addressLine4
            self.city = city
            self.region = region
            self.postalCode = postalCode
            self.country = country
        }
    }
}

extension Xero.Accounting.InvoiceAddress.InvoiceAddressType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FROM": .from
            case "TO": .to
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .from: "FROM"
        case .to: "TO"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.InvoiceAddress {
    public enum InvoiceAddressType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case from
        case to
        case other(String)
    }
}
