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
    public struct PaymentEventItem: Hashable, Sendable, JSON.Coded {
        @Named("resourceUrl")
        public var resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("resourceId")
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("eventDateUtc")
        public var eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventType")
        public var eventType: Xero.Webhooks.PaymentEventItem.EventType
        @Named("eventCategory")
        public let eventCategory: Xero.Webhooks.PaymentEventItem.EventCategory
        @Named("tenantId")
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("tenantType")
        public var tenantType: Xero.Webhooks.PaymentEventItem.TenantType
        public var data: Xero.Webhooks.PaymentEventItem.Data

        public init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.PaymentEventItem.EventType,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.PaymentEventItem.TenantType,
            data: Xero.Webhooks.PaymentEventItem.Data
        ) {
            self.resourceUrl = resourceUrl
            self.resourceId = resourceId
            self.eventDateUtc = eventDateUtc
            self.eventType = eventType
            self.tenantId = tenantId
            self.tenantType = tenantType
            self.data = data
            self.eventCategory = .payment
        }

        private init(
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Xero.Webhooks.PaymentEventItem.EventType,
            eventCategory: Xero.Webhooks.PaymentEventItem.EventCategory,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantType: Xero.Webhooks.PaymentEventItem.TenantType,
            data: Xero.Webhooks.PaymentEventItem.Data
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

extension Xero.Webhooks.PaymentEventItem.EventType {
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

extension Xero.Webhooks.PaymentEventItem.EventCategory {
    public var description: String { rawValue }
}

extension Xero.Webhooks.PaymentEventItem.TenantType {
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

extension Xero.Webhooks.PaymentEventItem.Data.PaymentType {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("ACCRECPAYMENT")].contains(json) { return .accrecpayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("ACCPAYPAYMENT")].contains(json) { return .accpaypayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("ARCREDITPAYMENT")].contains(json) { return .arcreditpayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("APCREDITPAYMENT")].contains(json) { return .apcreditpayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("AROVERPAYMENTPAYMENT")].contains(json) { return .aroverpaymentpayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("ARPREPAYMENTPAYMENT")].contains(json) { return .arprepaymentpayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("APPREPAYMENTPAYMENT")].contains(json) { return .apprepaymentpayment(try String.coder.parse(json: json)) }
                if json.isString && [.string("APOVERPAYMENTPAYMENT")].contains(json) { return .apoverpaymentpayment(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accrecpayment(let value): try String.coder.json(value)
                case .accpaypayment(let value): try String.coder.json(value)
                case .arcreditpayment(let value): try String.coder.json(value)
                case .apcreditpayment(let value): try String.coder.json(value)
                case .aroverpaymentpayment(let value): try String.coder.json(value)
                case .arprepaymentpayment(let value): try String.coder.json(value)
                case .apprepaymentpayment(let value): try String.coder.json(value)
                case .apoverpaymentpayment(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.PaymentEventItem.Data.Status {
    public static var coder: Xero.Webhooks.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("AUTHORISED")].contains(json) { return .authorised(try String.coder.parse(json: json)) }
                if json.isString && [.string("DELETED")].contains(json) { return .deleted(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authorised(let value): try String.coder.json(value)
                case .deleted(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Xero.Webhooks.PaymentEventItem.Data {
    public enum PaymentType: Hashable, Sendable, JSON.Coded {
        indirect case accrecpayment(String)
        indirect case accpaypayment(String)
        indirect case arcreditpayment(String)
        indirect case apcreditpayment(String)
        indirect case aroverpaymentpayment(String)
        indirect case arprepaymentpayment(String)
        indirect case apprepaymentpayment(String)
        indirect case apoverpaymentpayment(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.PaymentEventItem.Data {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case authorised(String)
        indirect case deleted(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.PaymentEventItem {
    public enum EventType: Hashable, Sendable, JSON.Coded {
        indirect case create(String)
        indirect case update(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.PaymentEventItem {
    public enum EventCategory: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payment = "PAYMENT"
    }
}

extension Xero.Webhooks.PaymentEventItem {
    public enum TenantType: Hashable, Sendable, JSON.Coded {
        indirect case organisation(String)
        indirect case application(String)
        case other(JSON)
    }
}

extension Xero.Webhooks.PaymentEventItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        @Named("PaymentType")
        public var paymentType: Xero.Webhooks.PaymentEventItem.Data.PaymentType
        @Named("Status")
        public var status: Xero.Webhooks.PaymentEventItem.Data.Status
        @Named("UpdatedDateUTCString")
        public var updatedDateUtcString: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            paymentType: Xero.Webhooks.PaymentEventItem.Data.PaymentType,
            status: Xero.Webhooks.PaymentEventItem.Data.Status,
            updatedDateUtcString: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.paymentType = paymentType
            self.status = status
            self.updatedDateUtcString = updatedDateUtcString
        }
    }
}
