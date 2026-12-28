public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XeroBankFeedsV2Contracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var feedConnections: XeroBankFeedsV2Contracts.API.FeedConnections { get }
        }
    }
}

extension XeroBankFeedsV2Contracts.API: HTTP.Interface {}
