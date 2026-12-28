public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("UserID")
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("EmailAddress")
        public var emailAddress: String?
        @Named("FirstName")
        public var firstName: String?
        @Named("LastName")
        public var lastName: String?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("IsSubscriber")
        public var isSubscriber: Bool?
        @Named("OrganisationRole")
        public var organisationRole: Xero.Accounting.User.OrganisationRole?

        public init(
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            emailAddress: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            updatedDateUtc: String? = nil,
            isSubscriber: Bool? = nil,
            organisationRole: Xero.Accounting.User.OrganisationRole? = nil
        ) {
            self.userId = userId
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
            self.updatedDateUtc = updatedDateUtc
            self.isSubscriber = isSubscriber
            self.organisationRole = organisationRole
        }
    }
}

extension Xero.Accounting.User.OrganisationRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "READONLY": .readonly
            case "INVOICEONLY": .invoiceonly
            case "STANDARD": .standard
            case "FINANCIALADVISER": .financialadviser
            case "MANAGEDCLIENT": .managedclient
            case "CASHBOOKCLIENT": .cashbookclient
            case "UNKNOWN": .unknown
            case "REMOVED": .removed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readonly: "READONLY"
        case .invoiceonly: "INVOICEONLY"
        case .standard: "STANDARD"
        case .financialadviser: "FINANCIALADVISER"
        case .managedclient: "MANAGEDCLIENT"
        case .cashbookclient: "CASHBOOKCLIENT"
        case .unknown: "UNKNOWN"
        case .removed: "REMOVED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.User {
    public enum OrganisationRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readonly
        case invoiceonly
        case standard
        case financialadviser
        case managedclient
        case cashbookclient
        case unknown
        case removed
        case other(String)
    }
}
