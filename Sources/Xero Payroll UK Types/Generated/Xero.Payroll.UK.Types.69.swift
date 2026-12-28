public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.UK {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EarningsOrder: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("statutoryDeductionCategory")
        public var statutoryDeductionCategory: Xero.Payroll.UK.EarningsOrder.StatutoryDeductionCategory?
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?

        public init(
            name: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            statutoryDeductionCategory: Xero.Payroll.UK.EarningsOrder.StatutoryDeductionCategory? = nil,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currentRecord: Bool? = nil
        ) {
            self.name = name
            self.id = id
            self.statutoryDeductionCategory = statutoryDeductionCategory
            self.liabilityAccountId = liabilityAccountId
            self.currentRecord = currentRecord
        }
    }
}

extension Xero.Payroll.UK.EarningsOrder.StatutoryDeductionCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AdditionalStudentLoan": .additionalStudentLoan
            case "ChildSupport": .childSupport
            case "CourtFines": .courtFines
            case "Creditor": .creditor
            case "FederalLevy": .federalLevy
            case "InlandRevenueArrears": .inlandRevenueArrears
            case "KiwiSaver": .kiwiSaver
            case "MsdRepayments": .msdRepayments
            case "NonPriorityOrder": .nonPriorityOrder
            case "PriorityOrder": .priorityOrder
            case "TableBased": .tableBased
            case "StudentLoan": .studentLoan
            case "VoluntaryStudentLoan": .voluntaryStudentLoan
            case "USChildSupport": .usChildSupport
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .additionalStudentLoan: "AdditionalStudentLoan"
        case .childSupport: "ChildSupport"
        case .courtFines: "CourtFines"
        case .creditor: "Creditor"
        case .federalLevy: "FederalLevy"
        case .inlandRevenueArrears: "InlandRevenueArrears"
        case .kiwiSaver: "KiwiSaver"
        case .msdRepayments: "MsdRepayments"
        case .nonPriorityOrder: "NonPriorityOrder"
        case .priorityOrder: "PriorityOrder"
        case .tableBased: "TableBased"
        case .studentLoan: "StudentLoan"
        case .voluntaryStudentLoan: "VoluntaryStudentLoan"
        case .usChildSupport: "USChildSupport"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.UK.EarningsOrder {
    public enum StatutoryDeductionCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case additionalStudentLoan
        case childSupport
        case courtFines
        case creditor
        case federalLevy
        case inlandRevenueArrears
        case kiwiSaver
        case msdRepayments
        case nonPriorityOrder
        case priorityOrder
        case tableBased
        case studentLoan
        case voluntaryStudentLoan
        case usChildSupport
        case other(String)
    }
}
