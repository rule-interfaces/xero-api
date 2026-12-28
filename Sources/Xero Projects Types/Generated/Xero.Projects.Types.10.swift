public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectUser: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var email: String?

        public init(userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, name: String? = nil, email: String? = nil) {
            self.userId = userId
            self.name = name
            self.email = email
        }
    }
}
