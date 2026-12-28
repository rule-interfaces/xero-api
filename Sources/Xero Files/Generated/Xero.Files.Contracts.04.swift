public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Xero_Files_Types

extension XeroFilesContracts.API.Associations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(_ query: XeroFilesContracts.API.Associations.Count.Request.GetQuery) async throws(Xero.Files.Failure) -> JSON
        }
    }
}

extension XeroFilesContracts.API.Associations.Count: HTTP.Interface {}

extension XeroFilesContracts.API.Associations.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files.xro/1.0/Associations/Count"
        HTTP.Query.form(XeroFilesContracts.API.Associations.Count.Request.GetQuery.self)
    }
}

extension XeroFilesContracts.API.Associations.Count {
    public enum Request {}
}

extension XeroFilesContracts.API.Associations.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ObjectIds")
        public var objectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(objectIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.objectIds = objectIds
        }
    }
}
