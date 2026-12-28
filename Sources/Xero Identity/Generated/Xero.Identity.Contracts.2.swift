public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroIdentityContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var connections: XeroIdentityContracts.API.Connections { get }
        }
    }
}

extension XeroIdentityContracts.API: HTTP.Interface {}
