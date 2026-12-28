public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var rate: Xero.Projects.Amount?
        @Named("chargeType")
        public var chargeType: Xero.Projects.Task.ChargeType?
        @Named("estimateMinutes")
        public var estimateMinutes: Int64?
        @Named("projectId")
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("totalMinutes")
        public var totalMinutes: Int64?
        @Named("totalAmount")
        public var totalAmount: Xero.Projects.Amount?
        @Named("minutesInvoiced")
        public var minutesInvoiced: Int64?
        @Named("minutesToBeInvoiced")
        public var minutesToBeInvoiced: Int64?
        @Named("fixedMinutes")
        public var fixedMinutes: Int64?
        @Named("nonChargeableMinutes")
        public var nonChargeableMinutes: Int64?
        @Named("amountToBeInvoiced")
        public var amountToBeInvoiced: Xero.Projects.Amount?
        @Named("amountInvoiced")
        public var amountInvoiced: Xero.Projects.Amount?
        public var status: Xero.Projects.Task.Status?

        public init(
            taskId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            rate: Xero.Projects.Amount? = nil,
            chargeType: Xero.Projects.Task.ChargeType? = nil,
            estimateMinutes: Int64? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            totalMinutes: Int64? = nil,
            totalAmount: Xero.Projects.Amount? = nil,
            minutesInvoiced: Int64? = nil,
            minutesToBeInvoiced: Int64? = nil,
            fixedMinutes: Int64? = nil,
            nonChargeableMinutes: Int64? = nil,
            amountToBeInvoiced: Xero.Projects.Amount? = nil,
            amountInvoiced: Xero.Projects.Amount? = nil,
            status: Xero.Projects.Task.Status? = nil
        ) {
            self.taskId = taskId
            self.name = name
            self.rate = rate
            self.chargeType = chargeType
            self.estimateMinutes = estimateMinutes
            self.projectId = projectId
            self.totalMinutes = totalMinutes
            self.totalAmount = totalAmount
            self.minutesInvoiced = minutesInvoiced
            self.minutesToBeInvoiced = minutesToBeInvoiced
            self.fixedMinutes = fixedMinutes
            self.nonChargeableMinutes = nonChargeableMinutes
            self.amountToBeInvoiced = amountToBeInvoiced
            self.amountInvoiced = amountInvoiced
            self.status = status
        }
    }
}

extension Xero.Projects.Task.ChargeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TIME": .time
            case "FIXED": .fixed
            case "NON_CHARGEABLE": .nonChargeable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .time: "TIME"
        case .fixed: "FIXED"
        case .nonChargeable: "NON_CHARGEABLE"
        case .other(let value): value
        }
    }
}

extension Xero.Projects.Task.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INVOICED": .invoiced
            case "LOCKED": .locked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .invoiced: "INVOICED"
        case .locked: "LOCKED"
        case .other(let value): value
        }
    }
}

extension Xero.Projects.Task {
    public enum ChargeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case time
        case fixed
        case nonChargeable
        case other(String)
    }
}

extension Xero.Projects.Task {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case invoiced
        case locked
        case other(String)
    }
}
