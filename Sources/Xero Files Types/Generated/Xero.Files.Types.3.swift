public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Files {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileObject: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("MimeType")
        public var mimeType: String?
        @Named("Size")
        public var size: Int64?
        @Named("CreatedDateUtc")
        public var createdDateUtc: String?
        @Named("UpdatedDateUtc")
        public var updatedDateUtc: String?
        @Named("User")
        public var user: Xero.Files.User?
        @Named("Id")
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("FolderId")
        public var folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            name: String? = nil,
            mimeType: String? = nil,
            size: Int64? = nil,
            createdDateUtc: String? = nil,
            updatedDateUtc: String? = nil,
            user: Xero.Files.User? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.name = name
            self.mimeType = mimeType
            self.size = size
            self.createdDateUtc = createdDateUtc
            self.updatedDateUtc = updatedDateUtc
            self.user = user
            self.id = id
            self.folderId = folderId
        }
    }
}
