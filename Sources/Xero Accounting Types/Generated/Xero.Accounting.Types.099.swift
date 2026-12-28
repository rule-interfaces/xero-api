public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxBreakdownComponent: Hashable, Sendable, JSON.Coded {
        @Named("TaxComponentId")
        public var taxComponentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("Type")
        public var type: Xero.Accounting.TaxBreakdownComponent.TypeValue?
        @Named("Name")
        public var name: String?
        @Named("TaxPercentage")
        public var taxPercentage: Double?
        @Named("TaxAmount")
        public var taxAmount: Double?
        @Named("TaxableAmount")
        public var taxableAmount: Double?
        @Named("NonTaxableAmount")
        public var nonTaxableAmount: Double?
        @Named("ExemptAmount")
        public var exemptAmount: Double?
        @Named("StateAssignedNo")
        public var stateAssignedNo: String?
        @Named("JurisdictionRegion")
        public var jurisdictionRegion: String?

        public init(
            taxComponentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: Xero.Accounting.TaxBreakdownComponent.TypeValue? = nil,
            name: String? = nil,
            taxPercentage: Double? = nil,
            taxAmount: Double? = nil,
            taxableAmount: Double? = nil,
            nonTaxableAmount: Double? = nil,
            exemptAmount: Double? = nil,
            stateAssignedNo: String? = nil,
            jurisdictionRegion: String? = nil
        ) {
            self.taxComponentId = taxComponentId
            self.type = type
            self.name = name
            self.taxPercentage = taxPercentage
            self.taxAmount = taxAmount
            self.taxableAmount = taxableAmount
            self.nonTaxableAmount = nonTaxableAmount
            self.exemptAmount = exemptAmount
            self.stateAssignedNo = stateAssignedNo
            self.jurisdictionRegion = jurisdictionRegion
        }
    }
}

extension Xero.Accounting.TaxBreakdownComponent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SYSGST/USCOUNTRY": .sysgstUscountry
            case "SYSGST/USSTATE": .sysgstUsstate
            case "SYSGST/USCOUNTY": .sysgstUscounty
            case "SYSGST/USCITY": .sysgstUscity
            case "SYSGST/USSPECIAL": .sysgstUsspecial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sysgstUscountry: "SYSGST/USCOUNTRY"
        case .sysgstUsstate: "SYSGST/USSTATE"
        case .sysgstUscounty: "SYSGST/USCOUNTY"
        case .sysgstUscity: "SYSGST/USCITY"
        case .sysgstUsspecial: "SYSGST/USSPECIAL"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.TaxBreakdownComponent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sysgstUscountry
        case sysgstUsstate
        case sysgstUscounty
        case sysgstUscity
        case sysgstUsspecial
        case other(String)
    }
}
