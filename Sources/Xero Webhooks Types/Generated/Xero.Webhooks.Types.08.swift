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
    public struct PrepaymentEventItem: Hashable, Sendable, JSON.Coded {
        @Named("resourceUrl")
        public var resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("resourceId")
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventDateUtc")
        public var eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventType")
        public var eventType: Xero.Webhooks.PrepaymentEventItem.EventType
        @Named("eventCategory")
        public let eventCategory: Xero.Webhooks.PrepaymentEventItem.EventCategory
        @Named("tenantId")
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("tenantType")
        public var tenantType: Xero.Webhooks.PrepaymentEventItem.TenantType
        public var data: Xero.Webhooks.PrepaymentEventItem.Data

        public init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.PrepaymentEventItem.EventType,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.PrepaymentEventItem.TenantType,
            data: Xero.Webhooks.PrepaymentEventItem.Data
        ) {
            self.resourceUrl = resourceUrl
            self.resourceId = resourceId
            self.eventDateUtc = eventDateUtc
            self.eventType = eventType
            self.tenantId = tenantId
            self.tenantType = tenantType
            self.data = data
            self.eventCategory = .prepayment
        }

        private init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.PrepaymentEventItem.EventType,
            eventCategory: Xero.Webhooks.PrepaymentEventItem.EventCategory,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.PrepaymentEventItem.TenantType,
            data: Xero.Webhooks.PrepaymentEventItem.Data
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

extension Xero.Webhooks.PrepaymentEventItem.EventType {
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

extension Xero.Webhooks.PrepaymentEventItem.EventCategory {
    public var description: String { rawValue }
}

extension Xero.Webhooks.PrepaymentEventItem.TenantType {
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

extension Xero.Webhooks.PrepaymentEventItem.Data.TypeValue {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("RECEIVE-PREPAYMENT")].contains(json) { return .receivePrepayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("SPEND-PREPAYMENT")].contains(json) { return .spendPrepayment(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .receivePrepayment(let value): try String.coder.json(value)
                case .spendPrepayment(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.PrepaymentEventItem.Data.Status {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("AUTHORISED")].contains(json) { return .authorised(try String.coder.parse(json: json)) }
                if json.isString && [.string("PAID")].contains(json) { return .paid(try String.coder.parse(json: json)) }
                if json.isString && [.string("VOIDED")].contains(json) { return .voided(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authorised(let value): try String.coder.json(value)
                case .paid(let value): try String.coder.json(value)
                case .voided(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.PrepaymentEventItem.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case receivePrepayment(String)
        indirect case spendPrepayment(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.PrepaymentEventItem.Data {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case authorised(String)
        indirect case paid(String)
        indirect case voided(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.PrepaymentEventItem {
    public enum EventType: Hashable, Sendable, JSON.Coded {
        indirect case create(String)
        indirect case update(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.PrepaymentEventItem {
    public enum EventCategory: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prepayment = "PREPAYMENT"
    }
}

extension Xero.Webhooks.PrepaymentEventItem {
    public enum TenantType: Hashable, Sendable, JSON.Coded {
        indirect case organisation(String)
        indirect case application(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.PrepaymentEventItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Xero.Webhooks.PrepaymentEventItem.Data.TypeValue
        @Named("Status")
        public var status: Xero.Webhooks.PrepaymentEventItem.Data.Status
        @Named("UpdatedDateUTCString")
        public var updatedDateUtcString: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(type: Xero.Webhooks.PrepaymentEventItem.Data.TypeValue, status: Xero.Webhooks.PrepaymentEventItem.Data.Status, updatedDateUtcString: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.type = type
            self.status = status
            self.updatedDateUtcString = updatedDateUtcString
        }
    }
}
