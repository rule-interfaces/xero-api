public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Files_Types

extension XeroFilesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inbox: Inbox.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Xero.Files.Failure) -> Xero.Files.Folder
        }
    }
}

extension XeroFilesContracts.API.Inbox: HTTP.Interface {}

extension XeroFilesContracts.API.Inbox.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files.xro/1.0/Inbox"
    }
}
