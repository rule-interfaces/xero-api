public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.App.Store {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        @Named("currentPeriodEnd")
        public var currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("organisationId")
        public var organisationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var plans: [Xero.App.Store.Plan]
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Xero.App.Store.Subscription.Status
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("testMode")
        public var testMode: Bool?

        public init(
            currentPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organisationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            plans: [Xero.App.Store.Plan],
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Xero.App.Store.Subscription.Status,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            testMode: Bool? = nil
        ) {
            self.currentPeriodEnd = currentPeriodEnd
            self.id = id
            self.organisationId = organisationId
            self.plans = plans
            self.startDate = startDate
            self.status = status
            self.endDate = endDate
            self.testMode = testMode
        }
    }
}

extension Xero.App.Store.Subscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "CANCELED": .canceled
            case "PAST_DUE": .pastDue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .canceled: "CANCELED"
        case .pastDue: "PAST_DUE"
        case .other(let value): value
        }
    }
}

extension Xero.App.Store.Subscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case pastDue
        case other(String)
    }
}
