public import Byte
public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import Xero_Files_Types

extension XeroFilesContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(fileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Files.Failure) -> [Byte]
        }
    }
}

extension XeroFilesContracts.API.Files.Content: HTTP.Interface {}

extension XeroFilesContracts.API.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files.xro/1.0/Files"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "Content"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Xero.Files.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Xero.Files.Failure.refusal)
    }
}
