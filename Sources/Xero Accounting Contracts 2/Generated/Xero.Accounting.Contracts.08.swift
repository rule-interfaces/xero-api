public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Xero_Accounting_Types

extension XeroAccountingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organisation: Organisation.Interface, Sendable {
        public protocol Interface {
            var actions: XeroAccountingContracts2.Organisation.Actions { get }
            var cisSettings: XeroAccountingContracts2.Organisation.CISSettings { get }
            func get() async throws(Xero.Accounting.Failure) -> Xero.Accounting.Organisations
        }
    }
}

extension XeroAccountingContracts2.Organisation: HTTP.Interface {}

extension XeroAccountingContracts2.Organisation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api.xro/2.0/Organisation"
    }
}
