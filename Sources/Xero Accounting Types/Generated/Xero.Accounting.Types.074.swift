import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Phone: Hashable, Sendable, JSON.Coded {
        @Named("PhoneType")
        public var phoneType: Xero.Accounting.Phone.PhoneType?
        @Named("PhoneNumber")
        public var phoneNumber: String?
        @Named("PhoneAreaCode")
        public var phoneAreaCode: String?
        @Named("PhoneCountryCode")
        public var phoneCountryCode: String?

        public init(phoneType: Xero.Accounting.Phone.PhoneType? = nil, phoneNumber: String? = nil, phoneAreaCode: String? = nil, phoneCountryCode: String? = nil) {
            self.phoneType = phoneType
            self.phoneNumber = phoneNumber
            self.phoneAreaCode = phoneAreaCode
            self.phoneCountryCode = phoneCountryCode
        }
    }
}

extension Xero.Accounting.Phone.PhoneType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "DDI": .ddi
            case "MOBILE": .mobile
            case "FAX": .fax
            case "OFFICE": .office
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .ddi: "DDI"
        case .mobile: "MOBILE"
        case .fax: "FAX"
        case .office: "OFFICE"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.Phone {
    public enum PhoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case ddi
        case mobile
        case fax
        case office
        case other(String)
    }
}
