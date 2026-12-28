public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Payroll.AU {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxLine: Hashable, Sendable, JSON.Coded {
        @Named("PayslipTaxLineID")
        public var payslipTaxLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Amount")
        public var amount: Double?
        @Named("TaxTypeName")
        public var taxTypeName: String?
        @Named("Description")
        public var description: String?
        @Named("ManualTaxType")
        public var manualTaxType: Xero.Payroll.AU.TaxLine.ManualTaxType?
        @Named("LiabilityAccount")
        public var liabilityAccount: String?

        public init(
            payslipTaxLineId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            amount: Double? = nil,
            taxTypeName: String? = nil,
            description: String? = nil,
            manualTaxType: Xero.Payroll.AU.TaxLine.ManualTaxType? = nil,
            liabilityAccount: String? = nil
        ) {
            self.payslipTaxLineId = payslipTaxLineId
            self.amount = amount
            self.taxTypeName = taxTypeName
            self.description = description
            self.manualTaxType = manualTaxType
            self.liabilityAccount = liabilityAccount
        }
    }
}

extension Xero.Payroll.AU.TaxLine.ManualTaxType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAYGMANUAL": .paygmanual
            case "ETPOMANUAL": .etpomanual
            case "ETPRMANUAL": .etprmanual
            case "SCHEDULE5MANUAL": .schedule5manual
            case "SCHEDULE5STSLMANUAL": .schedule5stslmanual
            case "SCHEDULE4MANUAL": .schedule4manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paygmanual: "PAYGMANUAL"
        case .etpomanual: "ETPOMANUAL"
        case .etprmanual: "ETPRMANUAL"
        case .schedule5manual: "SCHEDULE5MANUAL"
        case .schedule5stslmanual: "SCHEDULE5STSLMANUAL"
        case .schedule4manual: "SCHEDULE4MANUAL"
        case .other(let value): value
        }
    }
}

extension Xero.Payroll.AU.TaxLine {
    public enum ManualTaxType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paygmanual
        case etpomanual
        case etprmanual
        case schedule5manual
        case schedule5stslmanual
        case schedule4manual
        case other(String)
    }
}
