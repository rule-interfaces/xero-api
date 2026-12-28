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
    public struct ExistingAccount: ExistingAccount.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount.Request.Create
            ) async throws(Xero.Bank.Feeds.V2.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Xero.Bank.Feeds.V2.BulkFeedConnectionResponse>
        }
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount: HTTP.Interface {}

extension XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bankfeeds.xro/2.0/FeedConnections/ExistingAccount"
        HTTP.Body.json(XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Xero.Bank.Feeds.V2.BulkFeedConnectionResponse.Codec>>, Xero.Bank.Feeds.V2.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Xero.Bank.Feeds.V2.BulkFeedConnectionResponse.coder)), or: Xero.Bank.Feeds.V2.Failure.refusal)
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount {
    public enum Request {}
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [Xero.Bank.Feeds.V2.ExistingAccountFeedConnection]

        public init(items: [Xero.Bank.Feeds.V2.ExistingAccountFeedConnection]) {
            self.items = items
        }
    }
}
