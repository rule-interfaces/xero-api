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
    public struct OverpaymentEventItem: Hashable, Sendable, JSON.Coded {
        @Named("resourceUrl")
        public var resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("resourceId")
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventDateUtc")
        public var eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventType")
        public var eventType: Xero.Webhooks.OverpaymentEventItem.EventType
        @Named("eventCategory")
        public let eventCategory: Xero.Webhooks.OverpaymentEventItem.EventCategory
        @Named("tenantId")
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("tenantType")
        public var tenantType: Xero.Webhooks.OverpaymentEventItem.TenantType
        public var data: Xero.Webhooks.OverpaymentEventItem.Data

        public init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.OverpaymentEventItem.EventType,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.OverpaymentEventItem.TenantType,
            data: Xero.Webhooks.OverpaymentEventItem.Data
        ) {
            self.resourceUrl = resourceUrl
            self.resourceId = resourceId
            self.eventDateUtc = eventDateUtc
            self.eventType = eventType
            self.tenantId = tenantId
            self.tenantType = tenantType
            self.data = data
            self.eventCategory = .overpayment
        }

        private init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.OverpaymentEventItem.EventType,
            eventCategory: Xero.Webhooks.OverpaymentEventItem.EventCategory,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.OverpaymentEventItem.TenantType,
            data: Xero.Webhooks.OverpaymentEventItem.Data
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

extension Xero.Webhooks.OverpaymentEventItem.EventType {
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

extension Xero.Webhooks.OverpaymentEventItem.EventCategory {
    public var description: String { rawValue }
}

extension Xero.Webhooks.OverpaymentEventItem.TenantType {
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

extension Xero.Webhooks.OverpaymentEventItem.Data.TypeValue {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("RECEIVE-OVERPAYMENT")].contains(json) { return .receiveOverpayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("SPEND-OVERPAYMENT")].contains(json) { return .spendOverpayment(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .receiveOverpayment(let value): try String.coder.json(value)
                case .spendOverpayment(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.OverpaymentEventItem.Data.Status {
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

extension Xero.Webhooks.OverpaymentEventItem.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case receiveOverpayment(String)
        indirect case spendOverpayment(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.OverpaymentEventItem.Data {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case authorised(String)
        indirect case paid(String)
        indirect case voided(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.OverpaymentEventItem {
    public enum EventType: Hashable, Sendable, JSON.Coded {
        indirect case create(String)
        indirect case update(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.OverpaymentEventItem {
    public enum EventCategory: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overpayment = "OVERPAYMENT"
    }
}

extension Xero.Webhooks.OverpaymentEventItem {
    public enum TenantType: Hashable, Sendable, JSON.Coded {
        indirect case organisation(String)
        indirect case application(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.OverpaymentEventItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Xero.Webhooks.OverpaymentEventItem.Data.TypeValue
        @Named("Status")
        public var status: Xero.Webhooks.OverpaymentEventItem.Data.Status
        @Named("UpdatedDateUTCString")
        public var updatedDateUtcString: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            type: Xero.Webhooks.OverpaymentEventItem.Data.TypeValue,
            status: Xero.Webhooks.OverpaymentEventItem.Data.Status,
            updatedDateUtcString: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.type = type
            self.status = status
            self.updatedDateUtcString = updatedDateUtcString
        }
    }
}
