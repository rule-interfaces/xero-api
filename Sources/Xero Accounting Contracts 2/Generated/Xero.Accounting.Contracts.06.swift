public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Accounting_Types

extension XeroAccountingContracts2.Organisation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Actions
        }
    }
}

extension XeroAccountingContracts2.Organisation.Actions: HTTP.Interface {}

extension XeroAccountingContracts2.Organisation.Actions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Organisation/Actions"
    }
}
