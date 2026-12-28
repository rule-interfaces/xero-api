public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroBankFeedsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var feedConnections: XeroBankFeedsContracts.API.FeedConnections { get }
            var statements: XeroBankFeedsContracts.API.Statements { get }
        }
    }
}

extension XeroBankFeedsContracts.API: HTTP.Interface {}
