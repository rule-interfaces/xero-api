public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactGroup: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Status")
        public var status: Xero.Accounting.ContactGroup.Status?
        @Named("ContactGroupID")
        public var contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Contacts")
        public var contacts: [Xero.Accounting.Contact]?

        public init(
            name: String? = nil,
            status: Xero.Accounting.ContactGroup.Status? = nil,
            contactGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contacts: [Xero.Accounting.Contact]? = nil
        ) {
            self.name = name
            self.status = status
            self.contactGroupId = contactGroupId
            self.contacts = contacts
        }
    }
}

extension Xero.Accounting.ContactGroup.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DELETED": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deleted: "DELETED"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.ContactGroup {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case other(String)
    }
}
