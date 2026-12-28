public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenNinetyNineContact: Hashable, Sendable, JSON.Coded {
        @Named("Box1")
        public var box1: Double?
        @Named("Box2")
        public var box2: Double?
        @Named("Box3")
        public var box3: Double?
        @Named("Box4")
        public var box4: Double?
        @Named("Box5")
        public var box5: Double?
        @Named("Box6")
        public var box6: Double?
        @Named("Box7")
        public var box7: Double?
        @Named("Box8")
        public var box8: Double?
        @Named("Box9")
        public var box9: Double?
        @Named("Box10")
        public var box10: Double?
        @Named("Box11")
        public var box11: Double?
        @Named("Box13")
        public var box13: Double?
        @Named("Box14")
        public var box14: Double?
        @Named("Name")
        public var name: String?
        @Named("FederalTaxIDType")
        public var federalTaxIdType: String?
        @Named("City")
        public var city: String?
        @Named("Zip")
        public var zip: String?
        @Named("State")
        public var state: String?
        @Named("Email")
        public var email: String?
        @Named("StreetAddress")
        public var streetAddress: String?
        @Named("TaxID")
        public var taxId: String?
        @Named("ContactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("LegalName")
        public var legalName: String?
        @Named("BusinessName")
        public var businessName: String?
        @Named("FederalTaxClassification")
        public var federalTaxClassification: Xero.Accounting.TenNinetyNineContact.FederalTaxClassification?

        public init(
            box1: Double? = nil,
            box2: Double? = nil,
            box3: Double? = nil,
            box4: Double? = nil,
            box5: Double? = nil,
            box6: Double? = nil,
            box7: Double? = nil,
            box8: Double? = nil,
            box9: Double? = nil,
            box10: Double? = nil,
            box11: Double? = nil,
            box13: Double? = nil,
            box14: Double? = nil,
            name: String? = nil,
            federalTaxIdType: String? = nil,
            city: String? = nil,
            zip: String? = nil,
            state: String? = nil,
            email: String? = nil,
            streetAddress: String? = nil,
            taxId: String? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            legalName: String? = nil,
            businessName: String? = nil,
            federalTaxClassification: Xero.Accounting.TenNinetyNineContact.FederalTaxClassification? = nil
        ) {
            self.box1 = box1
            self.box2 = box2
            self.box3 = box3
            self.box4 = box4
            self.box5 = box5
            self.box6 = box6
            self.box7 = box7
            self.box8 = box8
            self.box9 = box9
            self.box10 = box10
            self.box11 = box11
            self.box13 = box13
            self.box14 = box14
            self.name = name
            self.federalTaxIdType = federalTaxIdType
            self.city = city
            self.zip = zip
            self.state = state
            self.email = email
            self.streetAddress = streetAddress
            self.taxId = taxId
            self.contactId = contactId
            self.legalName = legalName
            self.businessName = businessName
            self.federalTaxClassification = federalTaxClassification
        }
    }
}

extension Xero.Accounting.TenNinetyNineContact.FederalTaxClassification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SOLE_PROPRIETOR": .soleProprietor
            case "PARTNERSHIP": .partnership
            case "TRUST_OR_ESTATE": .trustOrEstate
            case "NONPROFIT": .nonprofit
            case "C_CORP": .cCorp
            case "S_CORP": .sCorp
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .soleProprietor: "SOLE_PROPRIETOR"
        case .partnership: "PARTNERSHIP"
        case .trustOrEstate: "TRUST_OR_ESTATE"
        case .nonprofit: "NONPROFIT"
        case .cCorp: "C_CORP"
        case .sCorp: "S_CORP"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Xero.Accounting.TenNinetyNineContact {
    public enum FederalTaxClassification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case soleProprietor
        case partnership
        case trustOrEstate
        case nonprofit
        case cCorp
        case sCorp
        case other
        case otherValue(String)
    }
}
