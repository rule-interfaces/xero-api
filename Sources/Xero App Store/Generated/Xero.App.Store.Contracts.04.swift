public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Xero_App_Store_Types

extension XeroAppStoreContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var items: XeroAppStoreContracts.API.Subscriptions.Items { get }
            var usageRecords: XeroAppStoreContracts.API.Subscriptions.UsageRecords { get }
            func get(subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.App.Store.Failure) -> Xero.App.Store.Subscription
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions: HTTP.Interface {}

extension XeroAppStoreContracts.API.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "appstore/2.0/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
