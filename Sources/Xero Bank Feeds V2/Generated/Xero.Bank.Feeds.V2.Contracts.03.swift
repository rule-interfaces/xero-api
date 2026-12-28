public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Xero_Bank_Feeds_V2_Types

extension XeroBankFeedsV2Contracts.API.FeedConnections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeleteRequests: DeleteRequests.Interface, Sendable {
        public protocol Interface {
            func delete(
                _ request: XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests.Request.Delete
            ) async throws(Xero.Bank.Feeds.V2.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Xero.Bank.Feeds.V2.BulkFeedConnectionResponse>
        }
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests: HTTP.Interface {}

extension XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bankfeeds.xro/2.0/FeedConnections/DeleteRequests"
        HTTP.Body.json(XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Xero.Bank.Feeds.V2.BulkFeedConnectionResponse.Codec>>, Xero.Bank.Feeds.V2.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Xero.Bank.Feeds.V2.BulkFeedConnectionResponse.coder)), or: Xero.Bank.Feeds.V2.Failure.refusal)
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests {
    public enum Request {}
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var items: [Xero.Bank.Feeds.V2.FeedConnectionToDelete]

        public init(items: [Xero.Bank.Feeds.V2.FeedConnectionToDelete]) {
            self.items = items
        }
    }
}
