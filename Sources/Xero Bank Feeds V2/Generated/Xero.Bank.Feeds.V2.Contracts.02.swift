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
    public struct NewAccount: NewAccount.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount.Request.Create
            ) async throws(Xero.Bank.Feeds.V2.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Xero.Bank.Feeds.V2.BulkFeedConnectionResponse>
        }
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount: HTTP.Interface {}

extension XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bankfeeds.xro/2.0/FeedConnections/NewAccount"
        HTTP.Body.json(XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Xero.Bank.Feeds.V2.BulkFeedConnectionResponse.Codec>>, Xero.Bank.Feeds.V2.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Xero.Bank.Feeds.V2.BulkFeedConnectionResponse.coder)), or: Xero.Bank.Feeds.V2.Failure.refusal)
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount {
    public enum Request {}
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [Xero.Bank.Feeds.V2.NewAccountFeedConnection]

        public init(items: [Xero.Bank.Feeds.V2.NewAccountFeedConnection]) {
            self.items = items
        }
    }
}
