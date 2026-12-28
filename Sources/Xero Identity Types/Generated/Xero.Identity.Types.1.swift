public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Identity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("tenantId")
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("authEventId")
        public var authEventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("tenantType")
        public var tenantType: String?
        @Named("tenantName")
        public var tenantName: String?
        @Named("createdDateUtc")
        public var createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedDateUtc")
        public var updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            authEventId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tenantType: String? = nil,
            tenantName: String? = nil,
            createdDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedDateUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.tenantId = tenantId
            self.authEventId = authEventId
            self.tenantType = tenantType
            self.tenantName = tenantName
            self.createdDateUtc = createdDateUtc
            self.updatedDateUtc = updatedDateUtc
        }
    }
}
