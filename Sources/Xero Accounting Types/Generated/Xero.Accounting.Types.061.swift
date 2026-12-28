import Coder_Macros
public import JSON
public import JSON_Macros

extension Xero.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxRate: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("TaxType")
        public var taxType: String?
        @Named("TaxComponents")
        public var taxComponents: [Xero.Accounting.TaxComponent]?
        @Named("Status")
        public var status: Xero.Accounting.TaxRate.Status?
        @Named("ReportTaxType")
        public var reportTaxType: Xero.Accounting.TaxRate.ReportTaxType?
        @Named("CanApplyToAssets")
        public var canApplyToAssets: Bool?
        @Named("CanApplyToEquity")
        public var canApplyToEquity: Bool?
        @Named("CanApplyToExpenses")
        public var canApplyToExpenses: Bool?
        @Named("CanApplyToLiabilities")
        public var canApplyToLiabilities: Bool?
        @Named("CanApplyToRevenue")
        public var canApplyToRevenue: Bool?
        @Named("DisplayTaxRate")
        public var displayTaxRate: Double?
        @Named("EffectiveRate")
        public var effectiveRate: Double?

        public init(
            name: String? = nil,
            taxType: String? = nil,
            taxComponents: [Xero.Accounting.TaxComponent]? = nil,
            status: Xero.Accounting.TaxRate.Status? = nil,
            reportTaxType: Xero.Accounting.TaxRate.ReportTaxType? = nil,
            canApplyToAssets: Bool? = nil,
            canApplyToEquity: Bool? = nil,
            canApplyToExpenses: Bool? = nil,
            canApplyToLiabilities: Bool? = nil,
            canApplyToRevenue: Bool? = nil,
            displayTaxRate: Double? = nil,
            effectiveRate: Double? = nil
        ) {
            self.name = name
            self.taxType = taxType
            self.taxComponents = taxComponents
            self.status = status
            self.reportTaxType = reportTaxType
            self.canApplyToAssets = canApplyToAssets
            self.canApplyToEquity = canApplyToEquity
            self.canApplyToExpenses = canApplyToExpenses
            self.canApplyToLiabilities = canApplyToLiabilities
            self.canApplyToRevenue = canApplyToRevenue
            self.displayTaxRate = displayTaxRate
            self.effectiveRate = effectiveRate
        }
    }
}

extension Xero.Accounting.TaxRate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DELETED": .deleted
            case "ARCHIVED": .archived
            case "PENDING": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deleted: "DELETED"
        case .archived: "ARCHIVED"
        case .pending: "PENDING"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.TaxRate.ReportTaxType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AVALARA": .avalara
            case "BASEXCLUDED": .basexcluded
            case "CAPITALSALESOUTPUT": .capitalsalesoutput
            case "CAPITALEXPENSESINPUT": .capitalexpensesinput
            case "ECOUTPUT": .ecoutput
            case "ECOUTPUTSERVICES": .ecoutputservices
            case "ECINPUT": .ecinput
            case "ECACQUISITIONS": .ecacquisitions
            case "EXEMPTEXPENSES": .exemptexpenses
            case "EXEMPTINPUT": .exemptinput
            case "EXEMPTOUTPUT": .exemptoutput
            case "GSTONIMPORTS": .gstonimports
            case "INPUT": .input
            case "INPUTTAXED": .inputtaxed
            case "MOSSSALES": .mosssales
            case "NONE": .none
            case "NONEOUTPUT": .noneoutput
            case "OUTPUT": .output
            case "PURCHASESINPUT": .purchasesinput
            case "SALESOUTPUT": .salesoutput
            case "EXEMPTCAPITAL": .exemptcapital
            case "EXEMPTEXPORT": .exemptexport
            case "CAPITALEXINPUT": .capitalexinput
            case "GSTONCAPIMPORTS": .gstoncapimports
            case "GSTONCAPITALIMPORTS": .gstoncapitalimports
            case "REVERSECHARGES": .reversecharges
            case "PAYMENTS": .payments
            case "INVOICE": .invoice
            case "CASH": .cash
            case "ACCRUAL": .accrual
            case "FLATRATECASH": .flatratecash
            case "FLATRATEACCRUAL": .flatrateaccrual
            case "ACCRUALS": .accruals
            case "TXCA": .txca
            case "SRCAS": .srcas
            case "DSOUTPUT": .dsoutput
            case "BLINPUT2": .blinput2
            case "EPINPUT": .epinput
            case "IMINPUT2": .iminput2
            case "MEINPUT": .meinput
            case "IGDSINPUT2": .igdsinput2
            case "ESN33OUTPUT": .esn33output
            case "OPINPUT": .opinput
            case "OSOUTPUT": .osoutput
            case "TXN33INPUT": .txn33input
            case "TXESSINPUT": .txessinput
            case "TXREINPUT": .txreinput
            case "TXPETINPUT": .txpetinput
            case "NRINPUT": .nrinput
            case "ES33OUTPUT": .es33output
            case "ZERORATEDINPUT": .zeroratedinput
            case "ZERORATEDOUTPUT": .zeroratedoutput
            case "DRCHARGESUPPLY": .drchargesupply
            case "DRCHARGE": .drcharge
            case "CAPINPUT": .capinput
            case "CAPIMPORTS": .capimports
            case "IMINPUT": .iminput
            case "INPUT2": .input2
            case "CIUINPUT": .ciuinput
            case "SRINPUT": .srinput
            case "OUTPUT2": .output2
            case "SROUTPUT": .sroutput
            case "CAPOUTPUT": .capoutput
            case "SROUTPUT2": .sroutput2
            case "CIUOUTPUT": .ciuoutput
            case "ZROUTPUT": .zroutput
            case "ZREXPORT": .zrexport
            case "ACC28PLUS": .acc28plus
            case "ACCUPTO28": .accupto28
            case "OTHEROUTPUT": .otheroutput
            case "SHOUTPUT": .shoutput
            case "ZRINPUT": .zrinput
            case "BADDEBT": .baddebt
            case "OTHERINPUT": .otherinput
            case "BADDEBTRELIEF": .baddebtrelief
            case "IGDSINPUT3": .igdsinput3
            case "SROVR": .srovr
            case "TOURISTREFUND": .touristrefund
            case "TXRCN33": .txrcn33
            case "TXRCRE": .txrcre
            case "TXRCESS": .txrcess
            case "TXRCTS": .txrcts
            case "CAPEXINPUT": .capexinput
            case "UNDEFINED": .undefined
            case "CAPEXOUTPUT": .capexoutput
            case "ZEROEXPOUTPUT": .zeroexpoutput
            case "GOODSIMPORT": .goodsimport
            case "NONEINPUT": .noneinput
            case "NOTREPORTED": .notreported
            case "SROVRRS": .srovrrs
            case "SROVRLVG": .srovrlvg
            case "SRLVG": .srlvg
            case "IM": .im
            case "IMESS": .imess
            case "IMN33": .imn33
            case "IMRE": .imre
            case "BADDEBTRECOVERY": .baddebtrecovery
            case "USSALESTAX": .ussalestax
            case "BLINPUT3": .blinput3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avalara: "AVALARA"
        case .basexcluded: "BASEXCLUDED"
        case .capitalsalesoutput: "CAPITALSALESOUTPUT"
        case .capitalexpensesinput: "CAPITALEXPENSESINPUT"
        case .ecoutput: "ECOUTPUT"
        case .ecoutputservices: "ECOUTPUTSERVICES"
        case .ecinput: "ECINPUT"
        case .ecacquisitions: "ECACQUISITIONS"
        case .exemptexpenses: "EXEMPTEXPENSES"
        case .exemptinput: "EXEMPTINPUT"
        case .exemptoutput: "EXEMPTOUTPUT"
        case .gstonimports: "GSTONIMPORTS"
        case .input: "INPUT"
        case .inputtaxed: "INPUTTAXED"
        case .mosssales: "MOSSSALES"
        case .none: "NONE"
        case .noneoutput: "NONEOUTPUT"
        case .output: "OUTPUT"
        case .purchasesinput: "PURCHASESINPUT"
        case .salesoutput: "SALESOUTPUT"
        case .exemptcapital: "EXEMPTCAPITAL"
        case .exemptexport: "EXEMPTEXPORT"
        case .capitalexinput: "CAPITALEXINPUT"
        case .gstoncapimports: "GSTONCAPIMPORTS"
        case .gstoncapitalimports: "GSTONCAPITALIMPORTS"
        case .reversecharges: "REVERSECHARGES"
        case .payments: "PAYMENTS"
        case .invoice: "INVOICE"
        case .cash: "CASH"
        case .accrual: "ACCRUAL"
        case .flatratecash: "FLATRATECASH"
        case .flatrateaccrual: "FLATRATEACCRUAL"
        case .accruals: "ACCRUALS"
        case .txca: "TXCA"
        case .srcas: "SRCAS"
        case .dsoutput: "DSOUTPUT"
        case .blinput2: "BLINPUT2"
        case .epinput: "EPINPUT"
        case .iminput2: "IMINPUT2"
        case .meinput: "MEINPUT"
        case .igdsinput2: "IGDSINPUT2"
        case .esn33output: "ESN33OUTPUT"
        case .opinput: "OPINPUT"
        case .osoutput: "OSOUTPUT"
        case .txn33input: "TXN33INPUT"
        case .txessinput: "TXESSINPUT"
        case .txreinput: "TXREINPUT"
        case .txpetinput: "TXPETINPUT"
        case .nrinput: "NRINPUT"
        case .es33output: "ES33OUTPUT"
        case .zeroratedinput: "ZERORATEDINPUT"
        case .zeroratedoutput: "ZERORATEDOUTPUT"
        case .drchargesupply: "DRCHARGESUPPLY"
        case .drcharge: "DRCHARGE"
        case .capinput: "CAPINPUT"
        case .capimports: "CAPIMPORTS"
        case .iminput: "IMINPUT"
        case .input2: "INPUT2"
        case .ciuinput: "CIUINPUT"
        case .srinput: "SRINPUT"
        case .output2: "OUTPUT2"
        case .sroutput: "SROUTPUT"
        case .capoutput: "CAPOUTPUT"
        case .sroutput2: "SROUTPUT2"
        case .ciuoutput: "CIUOUTPUT"
        case .zroutput: "ZROUTPUT"
        case .zrexport: "ZREXPORT"
        case .acc28plus: "ACC28PLUS"
        case .accupto28: "ACCUPTO28"
        case .otheroutput: "OTHEROUTPUT"
        case .shoutput: "SHOUTPUT"
        case .zrinput: "ZRINPUT"
        case .baddebt: "BADDEBT"
        case .otherinput: "OTHERINPUT"
        case .baddebtrelief: "BADDEBTRELIEF"
        case .igdsinput3: "IGDSINPUT3"
        case .srovr: "SROVR"
        case .touristrefund: "TOURISTREFUND"
        case .txrcn33: "TXRCN33"
        case .txrcre: "TXRCRE"
        case .txrcess: "TXRCESS"
        case .txrcts: "TXRCTS"
        case .capexinput: "CAPEXINPUT"
        case .undefined: "UNDEFINED"
        case .capexoutput: "CAPEXOUTPUT"
        case .zeroexpoutput: "ZEROEXPOUTPUT"
        case .goodsimport: "GOODSIMPORT"
        case .noneinput: "NONEINPUT"
        case .notreported: "NOTREPORTED"
        case .srovrrs: "SROVRRS"
        case .srovrlvg: "SROVRLVG"
        case .srlvg: "SRLVG"
        case .im: "IM"
        case .imess: "IMESS"
        case .imn33: "IMN33"
        case .imre: "IMRE"
        case .baddebtrecovery: "BADDEBTRECOVERY"
        case .ussalestax: "USSALESTAX"
        case .blinput3: "BLINPUT3"
        case .other(let value): value
        }
    }
}

extension Xero.Accounting.TaxRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case archived
        case pending
        case other(String)
    }
}

extension Xero.Accounting.TaxRate {
    public enum ReportTaxType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avalara
        case basexcluded
        case capitalsalesoutput
        case capitalexpensesinput
        case ecoutput
        case ecoutputservices
        case ecinput
        case ecacquisitions
        case exemptexpenses
        case exemptinput
        case exemptoutput
        case gstonimports
        case input
        case inputtaxed
        case mosssales
        case none
        case noneoutput
        case output
        case purchasesinput
        case salesoutput
        case exemptcapital
        case exemptexport
        case capitalexinput
        case gstoncapimports
        case gstoncapitalimports
        case reversecharges
        case payments
        case invoice
        case cash
        case accrual
        case flatratecash
        case flatrateaccrual
        case accruals
        case txca
        case srcas
        case dsoutput
        case blinput2
        case epinput
        case iminput2
        case meinput
        case igdsinput2
        case esn33output
        case opinput
        case osoutput
        case txn33input
        case txessinput
        case txreinput
        case txpetinput
        case nrinput
        case es33output
        case zeroratedinput
        case zeroratedoutput
        case drchargesupply
        case drcharge
        case capinput
        case capimports
        case iminput
        case input2
        case ciuinput
        case srinput
        case output2
        case sroutput
        case capoutput
        case sroutput2
        case ciuoutput
        case zroutput
        case zrexport
        case acc28plus
        case accupto28
        case otheroutput
        case shoutput
        case zrinput
        case baddebt
        case otherinput
        case baddebtrelief
        case igdsinput3
        case srovr
        case touristrefund
        case txrcn33
        case txrcre
        case txrcess
        case txrcts
        case capexinput
        case undefined
        case capexoutput
        case zeroexpoutput
        case goodsimport
        case noneinput
        case notreported
        case srovrrs
        case srovrlvg
        case srlvg
        case im
        case imess
        case imn33
        case imre
        case baddebtrecovery
        case ussalestax
        case blinput3
        case other(String)
    }
}
