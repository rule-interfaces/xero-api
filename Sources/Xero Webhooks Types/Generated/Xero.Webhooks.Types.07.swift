public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNoteEventItem: Hashable, Sendable, JSON.Coded {
        @Named("resourceUrl")
        public var resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("resourceId")
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventDateUtc")
        public var eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventType")
        public var eventType: Xero.Webhooks.CreditNoteEventItem.EventType
        @Named("eventCategory")
        public let eventCategory: Xero.Webhooks.CreditNoteEventItem.EventCategory
        @Named("tenantId")
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("tenantType")
        public var tenantType: Xero.Webhooks.CreditNoteEventItem.TenantType
        public var data: Xero.Webhooks.CreditNoteEventItem.Data

        public init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.CreditNoteEventItem.EventType,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.CreditNoteEventItem.TenantType,
            data: Xero.Webhooks.CreditNoteEventItem.Data
        ) {
            self.resourceUrl = resourceUrl
            self.resourceId = resourceId
            self.eventDateUtc = eventDateUtc
            self.eventType = eventType
            self.tenantId = tenantId
            self.tenantType = tenantType
            self.data = data
            self.eventCategory = .creditnote
        }

        private init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.CreditNoteEventItem.EventType,
            eventCategory: Xero.Webhooks.CreditNoteEventItem.EventCategory,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.CreditNoteEventItem.TenantType,
            data: Xero.Webhooks.CreditNoteEventItem.Data
        ) {
            self.resourceUrl = resourceUrl
            self.resourceId = resourceId
            self.eventDateUtc = eventDateUtc
            self.eventType = eventType
            self.eventCategory = eventCategory
            self.tenantId = tenantId
            self.tenantType = tenantType
            self.data = data
        }
    }
}

extension Xero.Webhooks.CreditNoteEventItem.EventType {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("CREATE")].contains(json) { return .create(try String.coder.parse(json: json)) }
                if json.isString && [.string("UPDATE")].contains(json) { return .update(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .create(let value): try String.coder.json(value)
                case .update(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.CreditNoteEventItem.EventCategory {
    public var description: String { rawValue }
}

extension Xero.Webhooks.CreditNoteEventItem.TenantType {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("ORGANISATION")].contains(json) { return .organisation(try String.coder.parse(json: json)) }
                if json.isString && [.string("APPLICATION")].contains(json) { return .application(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organisation(let value): try String.coder.json(value)
                case .application(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.CreditNoteEventItem.Data.TypeValue {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("ACCPAYCREDIT")].contains(json) { return .accpaycredit(try String.coder.parse(json: json)) }
                if json.isString && [.string("ACCRECCREDIT")].contains(json) { return .accreccredit(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accpaycredit(let value): try String.coder.json(value)
                case .accreccredit(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.CreditNoteEventItem.Data.Status {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("DRAFT")].contains(json) { return .draft(try String.coder.parse(json: json)) }
                if json.isString && [.string("SUBMITTED")].contains(json) { return .submitted(try String.coder.parse(json: json)) }
                if json.isString && [.string("DELETED")].contains(json) { return .deleted(try String.coder.parse(json: json)) }
                if json.isString && [.string("AUTHORISED")].contains(json) { return .authorised(try String.coder.parse(json: json)) }
                if json.isString && [.string("PAID")].contains(json) { return .paid(try String.coder.parse(json: json)) }
                if json.isString && [.string("VOIDED")].contains(json) { return .voided(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .draft(let value): try String.coder.json(value)
                case .submitted(let value): try String.coder.json(value)
                case .deleted(let value): try String.coder.json(value)
                case .authorised(let value): try String.coder.json(value)
                case .paid(let value): try String.coder.json(value)
                case .voided(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.CreditNoteEventItem.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case accpaycredit(String)
        indirect case accreccredit(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.CreditNoteEventItem.Data {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case draft(String)
        indirect case submitted(String)
        indirect case deleted(String)
        indirect case authorised(String)
        indirect case paid(String)
        indirect case voided(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.CreditNoteEventItem {
    public enum EventType: Hashable, Sendable, JSON.Coded {
        indirect case create(String)
        indirect case update(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.CreditNoteEventItem {
    public enum EventCategory: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case creditnote = "CREDITNOTE"
    }
}

extension Xero.Webhooks.CreditNoteEventItem {
    public enum TenantType: Hashable, Sendable, JSON.Coded {
        indirect case organisation(String)
        indirect case application(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.CreditNoteEventItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Xero.Webhooks.CreditNoteEventItem.Data.TypeValue
        @Named("Status")
        public var status: Xero.Webhooks.CreditNoteEventItem.Data.Status

        public init(type: Xero.Webhooks.CreditNoteEventItem.Data.TypeValue, status: Xero.Webhooks.CreditNoteEventItem.Data.Status) {
            self.type = type
            self.status = status
        }
    }
}
