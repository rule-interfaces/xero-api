public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeductionType: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("AccountCode")
        public var accountCode: String?
        @Named("ReducesTax")
        public var reducesTax: Bool?
        @Named("ReducesSuper")
        public var reducesSuper: Bool?
        @Named("IsExemptFromW1")
        public var isExemptFromW1: Bool?
        @Named("DeductionTypeID")
        public var deductionTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("UpdatedDateUTC")
        public var updatedDateUtc: String?
        @Named("DeductionCategory")
        public var deductionCategory: Xero.Payroll.AU.DeductionType.DeductionCategory?
        @Named("CurrentRecord")
        public var currentRecord: Bool?

        public init(
            name: String? = nil,
            accountCode: String? = nil,
            reducesTax: Bool? = nil,
            reducesSuper: Bool? = nil,
            isExemptFromW1: Bool? = nil,
            deductionTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedDateUtc: String? = nil,
            deductionCategory: Xero.Payroll.AU.DeductionType.DeductionCategory? = nil,
            currentRecord: Bool? = nil
        ) {
            self.name = name
            self.accountCode = accountCode
            self.reducesTax = reducesTax
            self.reducesSuper = reducesSuper
            self.isExemptFromW1 = isExemptFromW1
            self.deductionTypeId = deductionTypeId
            self.updatedDateUtc = updatedDateUtc
            self.deductionCategory = deductionCategory
            self.currentRecord = currentRecord
        }
    }
}

extension Xero.Payroll.AU.DeductionType.DeductionCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "UNIONFEES": .unionfees
            case "WORKPLACEGIVING": .workplacegiving
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .unionfees: "UNIONFEES"
        case .workplacegiving: "WORKPLACEGIVING"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.DeductionType {
    public enum DeductionCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case unionfees
        case workplacegiving
        case other(String)
    }
}
