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

extension XeroAppStoreContracts.API.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageRecords: UsageRecords.Interface, Sendable {
        public protocol Interface {
            func list(subscriptionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Xero.App.Store.Failure) -> Xero.App.Store.UsageRecordsList
        }
    }
}

extension XeroAppStoreContracts.API.Subscriptions.UsageRecords: HTTP.Interface {}

extension XeroAppStoreContracts.API.Subscriptions.UsageRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "appstore/2.0/subscriptions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "usage-records"
    }
}
