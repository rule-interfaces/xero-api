public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.NZ {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deduction: Hashable, Sendable, JSON.Coded {
        @Named("deductionName")
        public var deductionName: String
        @Named("deductionCategory")
        public var deductionCategory: Xero.Payroll.NZ.Deduction.DeductionCategory
        @Named("liabilityAccountId")
        public var liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("deductionId")
        public var deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currentRecord")
        public var currentRecord: Bool?
        @Named("standardAmount")
        public var standardAmount: Double?

        public init(
            deductionName: String,
            deductionCategory: Xero.Payroll.NZ.Deduction.DeductionCategory,
            liabilityAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            deductionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currentRecord: Bool? = nil,
            standardAmount: Double? = nil
        ) {
            self.deductionName = deductionName
            self.deductionCategory = deductionCategory
            self.liabilityAccountId = liabilityAccountId
            self.deductionId = deductionId
            self.currentRecord = currentRecord
            self.standardAmount = standardAmount
        }
    }
}

extension Xero.Payroll.NZ.Deduction.DeductionCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PayrollGiving": .payrollGiving
            case "KiwiSaverVoluntaryContributions": .kiwiSaverVoluntaryContributions
            case "Superannuation": .superannuation
            case "NzOther": .nzOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payrollGiving: "PayrollGiving"
        case .kiwiSaverVoluntaryContributions: "KiwiSaverVoluntaryContributions"
        case .superannuation: "Superannuation"
        case .nzOther: "NzOther"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.NZ.Deduction {
    public enum DeductionCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payrollGiving
        case kiwiSaverVoluntaryContributions
        case superannuation
        case nzOther
        case other(String)
    }
}
