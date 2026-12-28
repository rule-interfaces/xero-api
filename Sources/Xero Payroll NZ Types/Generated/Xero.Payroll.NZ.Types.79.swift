public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatutoryDeduction: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        @Named("statutoryDeductionCategory")
        public var statutoryDeductionCategory: Xero.Payroll.NZ.StatutoryDeduction.StatutoryDeductionCategory?
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            statutoryDeductionCategory: Xero.Payroll.NZ.StatutoryDeduction.StatutoryDeductionCategory? = nil,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currentRecord: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.statutoryDeductionCategory = statutoryDeductionCategory
            self.liabilityAccountId = liabilityAccountId
            self.currentRecord = currentRecord
        }
    }
}

extension Xero.Payroll.NZ.StatutoryDeduction.StatutoryDeductionCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PriorityOrder": .priorityOrder
            case "NonPriorityOrder": .nonPriorityOrder
            case "TableBased": .tableBased
            case "ChildSupport": .childSupport
            case "CourtFines": .courtFines
            case "InlandRevenueArrears": .inlandRevenueArrears
            case "MsdRepayments": .msdRepayments
            case "StudentLoan": .studentLoan
            case "AdditionalStudentLoan": .additionalStudentLoan
            case "VoluntaryStudentLoan": .voluntaryStudentLoan
            case "KiwiSaver": .kiwiSaver
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .priorityOrder: "PriorityOrder"
        case .nonPriorityOrder: "NonPriorityOrder"
        case .tableBased: "TableBased"
        case .childSupport: "ChildSupport"
        case .courtFines: "CourtFines"
        case .inlandRevenueArrears: "InlandRevenueArrears"
        case .msdRepayments: "MsdRepayments"
        case .studentLoan: "StudentLoan"
        case .additionalStudentLoan: "AdditionalStudentLoan"
        case .voluntaryStudentLoan: "VoluntaryStudentLoan"
        case .kiwiSaver: "KiwiSaver"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.StatutoryDeduction {
    public enum StatutoryDeductionCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case priorityOrder
        case nonPriorityOrder
        case tableBased
        case childSupport
        case courtFines
        case inlandRevenueArrears
        case msdRepayments
        case studentLoan
        case additionalStudentLoan
        case voluntaryStudentLoan
        case kiwiSaver
        case other(String)
    }
}
