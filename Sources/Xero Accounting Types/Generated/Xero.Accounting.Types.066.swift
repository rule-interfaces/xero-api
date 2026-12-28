public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        @Named("AttachmentID")
        public var attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("FileName")
        public var fileName: String?
        @Named("Url")
        public var url: String?
        @Named("MimeType")
        public var mimeType: String?
        @Named("ContentLength")
        public var contentLength: Int64?
        @Named("IncludeOnline")
        public var includeOnline: Bool?

        public init(
            attachmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            fileName: String? = nil,
            url: String? = nil,
            mimeType: String? = nil,
            contentLength: Int64? = nil,
            includeOnline: Bool? = nil
        ) {
            self.attachmentId = attachmentId
            self.fileName = fileName
            self.url = url
            self.mimeType = mimeType
            self.contentLength = contentLength
            self.includeOnline = includeOnline
        }
    }
}
