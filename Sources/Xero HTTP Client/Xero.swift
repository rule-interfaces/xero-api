#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Xero

    extension Xero {
        public static func origin() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://api.xero.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: IETF.RFC.`6750`.Bearer,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token)
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: IETF.RFC.`6750`.Bearer,
            tenant: Xero.Tenant,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Self.client(at: origin, token: token, over: client)
                .header(IETF.RFC.`9110`.Field(name: Xero.Tenant.field, value: try .init(tenant.description)))
        }
    }
#endif
