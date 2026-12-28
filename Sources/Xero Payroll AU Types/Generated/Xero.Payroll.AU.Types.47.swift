public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveLine: Hashable, Sendable, JSON.Coded {
        @Named("IsQualifyingEarnings")
        public var isQualifyingEarnings: Bool
        @Named("LeaveTypeID")
        public var leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("CalculationType")
        public var calculationType: Xero.Payroll.AU.LeaveLine.CalculationType?
        @Named("EntitlementFinalPayPayoutType")
        public var entitlementFinalPayPayoutType: Xero.Payroll.AU.LeaveLine.EntitlementFinalPayPayoutType?
        @Named("EmploymentTerminationPaymentType")
        public var employmentTerminationPaymentType: Xero.Payroll.AU.LeaveLine.EmploymentTerminationPaymentType?
        @Named("IncludeSuperannuationGuaranteeContribution")
        public var includeSuperannuationGuaranteeContribution: Bool?
        @Named("NumberOfUnits")
        public var numberOfUnits: Double?
        @Named("AnnualNumberOfUnits")
        public var annualNumberOfUnits: Double?
        @Named("FullTimeNumberOfUnitsPerPeriod")
        public var fullTimeNumberOfUnitsPerPeriod: Double?

        public init(
            isQualifyingEarnings: Bool,
            leaveTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            calculationType: Xero.Payroll.AU.LeaveLine.CalculationType? = nil,
            entitlementFinalPayPayoutType: Xero.Payroll.AU.LeaveLine.EntitlementFinalPayPayoutType? = nil,
            employmentTerminationPaymentType: Xero.Payroll.AU.LeaveLine.EmploymentTerminationPaymentType? = nil,
            includeSuperannuationGuaranteeContribution: Bool? = nil,
            numberOfUnits: Double? = nil,
            annualNumberOfUnits: Double? = nil,
            fullTimeNumberOfUnitsPerPeriod: Double? = nil
        ) {
            self.isQualifyingEarnings = isQualifyingEarnings
            self.leaveTypeId = leaveTypeId
            self.calculationType = calculationType
            self.entitlementFinalPayPayoutType = entitlementFinalPayPayoutType
            self.employmentTerminationPaymentType = employmentTerminationPaymentType
            self.includeSuperannuationGuaranteeContribution = includeSuperannuationGuaranteeContribution
            self.numberOfUnits = numberOfUnits
            self.annualNumberOfUnits = annualNumberOfUnits
            self.fullTimeNumberOfUnitsPerPeriod = fullTimeNumberOfUnitsPerPeriod
        }
    }
}

extension Xero.Payroll.AU.LeaveLine.CalculationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOCALCULATIONREQUIRED": .nocalculationrequired
            case "FIXEDAMOUNTEACHPERIOD": .fixedamounteachperiod
            case "ENTERRATEINPAYTEMPLATE": .enterrateinpaytemplate
            case "BASEDONORDINARYEARNINGS": .basedonordinaryearnings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nocalculationrequired: "NOCALCULATIONREQUIRED"
        case .fixedamounteachperiod: "FIXEDAMOUNTEACHPERIOD"
        case .enterrateinpaytemplate: "ENTERRATEINPAYTEMPLATE"
        case .basedonordinaryearnings: "BASEDONORDINARYEARNINGS"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.LeaveLine.EntitlementFinalPayPayoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOTPAIDOUT": .notpaidout
            case "PAIDOUT": .paidout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notpaidout: "NOTPAIDOUT"
        case .paidout: "PAIDOUT"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.LeaveLine.EmploymentTerminationPaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "O": .o
            case "R": .r
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .o: "O"
        case .r: "R"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.LeaveLine {
    public enum CalculationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nocalculationrequired
        case fixedamounteachperiod
        case enterrateinpaytemplate
        case basedonordinaryearnings
        case other(String)
    }
}

extension Xero.Payroll.AU.LeaveLine {
    public enum EntitlementFinalPayPayoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notpaidout
        case paidout
        case other(String)
    }
}

extension Xero.Payroll.AU.LeaveLine {
    public enum EmploymentTerminationPaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case o
        case r
        case other(String)
    }
}
