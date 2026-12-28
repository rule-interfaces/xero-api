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
import JSON
import JSON_IETF_RFC_9562
public import Xero_Bank_Feeds_V2_Types

extension XeroBankFeedsV2Contracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeedConnections: FeedConnections.Interface, Sendable {
        public protocol Interface {
            var existingAccount: XeroBankFeedsV2Contracts.API.FeedConnections.ExistingAccount { get }
            var newAccount: XeroBankFeedsV2Contracts.API.FeedConnections.NewAccount { get }
            var deleteRequests: XeroBankFeedsV2Contracts.API.FeedConnections.DeleteRequests { get }
            func list(_ query: XeroBankFeedsV2Contracts.API.FeedConnections.Request.ListQuery) async throws(Xero.Bank.Feeds.V2.Failure) -> Xero.Bank.Feeds.V2.PagedFeedConnections
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.Bank.Feeds.V2.Failure) -> Xero.Bank.Feeds.V2.FeedConnection
        }
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections: HTTP.Interface {}

extension XeroBankFeedsV2Contracts.API.FeedConnections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bankfeeds.xro/2.0/FeedConnections"
        HTTP.Query.form(XeroBankFeedsV2Contracts.API.FeedConnections.Request.ListQuery.self)
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bankfeeds.xro/2.0/FeedConnections"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension XeroBankFeedsV2Contracts.API.FeedConnections {
    public enum Request {}
}

extension XeroBankFeedsV2Contracts.API.FeedConnections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(page: Int32? = nil, pageSize: Int32? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}
