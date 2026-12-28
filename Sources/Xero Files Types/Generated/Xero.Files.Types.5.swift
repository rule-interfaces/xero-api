public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("FileCount")
        public var fileCount: Int64?
        @Named("Email")
        public var email: String?
        @Named("IsInbox")
        public var isInbox: Bool?
        @Named("Id")
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String? = nil, fileCount: Int64? = nil, email: String? = nil, isInbox: Bool? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.fileCount = fileCount
            self.email = email
            self.isInbox = isInbox
            self.id = id
        }
    }
}
