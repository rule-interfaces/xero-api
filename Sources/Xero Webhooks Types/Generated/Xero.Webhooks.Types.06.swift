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
    public struct WebhookEventItem: Hashable, Sendable, JSON.Coded {
        @Named("resourceUrl")
        public var resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("resourceId")
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventDateUtc")
        public var eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventType")
        public var eventType: Xero.Webhooks.WebhookEventItem.EventType
        @Named("eventCategory")
        public var eventCategory: Xero.Webhooks.WebhookEventItem.EventCategory
        @Named("tenantId")
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("tenantType")
        public var tenantType: Xero.Webhooks.WebhookEventItem.TenantType

        public init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.WebhookEventItem.EventType,
            eventCategory: Xero.Webhooks.WebhookEventItem.EventCategory,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.WebhookEventItem.TenantType
        ) {
            self.resourceUrl = resourceUrl
            self.resourceId = resourceId
            self.eventDateUtc = eventDateUtc
            self.eventType = eventType
            self.eventCategory = eventCategory
            self.tenantId = tenantId
            self.tenantType = tenantType
        }
    }
}

extension Xero.Webhooks.WebhookEventItem.EventType {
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

extension Xero.Webhooks.WebhookEventItem.EventCategory {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("CONTACT")].contains(json) { return .contact(try String.coder.parse(json: json)) }
                if json.isString && [.string("INVOICE")].contains(json) { return .invoice(try String.coder.parse(json: json)) }
                if json.isString && [.string("SUBSCRIPTION")].contains(json) { return .subscription(try String.coder.parse(json: json)) }
                if json.isString && [.string("CREDITNOTE")].contains(json) { return .creditnote(try String.coder.parse(json: json)) }
                if json.isString && [.string("PREPAYMENT")].contains(json) { return .prepayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("OVERPAYMENT")].contains(json) { return .overpayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("PAYMENT")].contains(json) { return .payment(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contact(let value): try String.coder.json(value)
                case .invoice(let value): try String.coder.json(value)
                case .subscription(let value): try String.coder.json(value)
                case .creditnote(let value): try String.coder.json(value)
                case .prepayment(let value): try String.coder.json(value)
                case .overpayment(let value): try String.coder.json(value)
                case .payment(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.WebhookEventItem.TenantType {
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

extension Xero.Webhooks.WebhookEventItem {
    public enum EventType: Hashable, Sendable, JSON.Coded {
        indirect case create(String)
        indirect case update(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.WebhookEventItem {
    public enum EventCategory: Hashable, Sendable, JSON.Coded {
        indirect case contact(String)
        indirect case invoice(String)
        indirect case subscription(String)
        indirect case creditnote(String)
        indirect case prepayment(String)
        indirect case overpayment(String)
        indirect case payment(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.WebhookEventItem {
    public enum TenantType: Hashable, Sendable, JSON.Coded {
        indirect case organisation(String)
        indirect case application(String)
        case other(JSON)
    }
}
