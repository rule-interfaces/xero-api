public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("Name")
        public var name: String?
        @Named("FirstName")
        public var firstName: String?
        @Named("LastName")
        public var lastName: String?
        @Named("FullName")
        public var fullName: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String? = nil, firstName: String? = nil, lastName: String? = nil, fullName: String? = nil) {
            self.id = id
            self.name = name
            self.firstName = firstName
            self.lastName = lastName
            self.fullName = fullName
        }
    }
}
