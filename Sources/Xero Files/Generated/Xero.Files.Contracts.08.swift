public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroFilesContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var files: XeroFilesContracts.API.Files { get }
            var associations: XeroFilesContracts.API.Associations { get }
            var folders: XeroFilesContracts.API.Folders { get }
            var inbox: XeroFilesContracts.API.Inbox { get }
        }
    }
}

extension XeroFilesContracts.API: HTTP.Interface {}
