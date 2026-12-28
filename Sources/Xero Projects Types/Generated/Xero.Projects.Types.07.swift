public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Xero.Projects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("projectId")
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("contactId")
        public var contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("currencyCode")
        public var currencyCode: Xero.Projects.Project.CurrencyCode?
        @Named("minutesLogged")
        public var minutesLogged: Int64?
        @Named("totalTaskAmount")
        public var totalTaskAmount: Xero.Projects.Amount?
        @Named("totalExpenseAmount")
        public var totalExpenseAmount: Xero.Projects.Amount?
        @Named("estimateAmount")
        public var estimateAmount: Xero.Projects.Amount?
        @Named("minutesToBeInvoiced")
        public var minutesToBeInvoiced: Int64?
        @Named("taskAmountToBeInvoiced")
        public var taskAmountToBeInvoiced: Xero.Projects.Amount?
        @Named("taskAmountInvoiced")
        public var taskAmountInvoiced: Xero.Projects.Amount?
        @Named("expenseAmountToBeInvoiced")
        public var expenseAmountToBeInvoiced: Xero.Projects.Amount?
        @Named("expenseAmountInvoiced")
        public var expenseAmountInvoiced: Xero.Projects.Amount?
        @Named("projectAmountInvoiced")
        public var projectAmountInvoiced: Xero.Projects.Amount?
        public var deposit: Xero.Projects.Amount?
        @Named("depositApplied")
        public var depositApplied: Xero.Projects.Amount?
        @Named("creditNoteAmount")
        public var creditNoteAmount: Xero.Projects.Amount?
        @Named("deadlineUtc")
        public var deadlineUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("totalInvoiced")
        public var totalInvoiced: Xero.Projects.Amount?
        @Named("totalToBeInvoiced")
        public var totalToBeInvoiced: Xero.Projects.Amount?
        public var estimate: Xero.Projects.Amount?
        public var status: Xero.Projects.Project.Status?

        public init(
            name: String,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            contactId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            currencyCode: Xero.Projects.Project.CurrencyCode? = nil,
            minutesLogged: Int64? = nil,
            totalTaskAmount: Xero.Projects.Amount? = nil,
            totalExpenseAmount: Xero.Projects.Amount? = nil,
            estimateAmount: Xero.Projects.Amount? = nil,
            minutesToBeInvoiced: Int64? = nil,
            taskAmountToBeInvoiced: Xero.Projects.Amount? = nil,
            taskAmountInvoiced: Xero.Projects.Amount? = nil,
            expenseAmountToBeInvoiced: Xero.Projects.Amount? = nil,
            expenseAmountInvoiced: Xero.Projects.Amount? = nil,
            projectAmountInvoiced: Xero.Projects.Amount? = nil,
            deposit: Xero.Projects.Amount? = nil,
            depositApplied: Xero.Projects.Amount? = nil,
            creditNoteAmount: Xero.Projects.Amount? = nil,
            deadlineUtc: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totalInvoiced: Xero.Projects.Amount? = nil,
            totalToBeInvoiced: Xero.Projects.Amount? = nil,
            estimate: Xero.Projects.Amount? = nil,
            status: Xero.Projects.Project.Status? = nil
        ) {
            self.name = name
            self.projectId = projectId
            self.contactId = contactId
            self.currencyCode = currencyCode
            self.minutesLogged = minutesLogged
            self.totalTaskAmount = totalTaskAmount
            self.totalExpenseAmount = totalExpenseAmount
            self.estimateAmount = estimateAmount
            self.minutesToBeInvoiced = minutesToBeInvoiced
            self.taskAmountToBeInvoiced = taskAmountToBeInvoiced
            self.taskAmountInvoiced = taskAmountInvoiced
            self.expenseAmountToBeInvoiced = expenseAmountToBeInvoiced
            self.expenseAmountInvoiced = expenseAmountInvoiced
            self.projectAmountInvoiced = projectAmountInvoiced
            self.deposit = deposit
            self.depositApplied = depositApplied
            self.creditNoteAmount = creditNoteAmount
            self.deadlineUtc = deadlineUtc
            self.totalInvoiced = totalInvoiced
            self.totalToBeInvoiced = totalToBeInvoiced
            self.estimate = estimate
            self.status = status
        }
    }
}

extension Xero.Projects.Project.CurrencyCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AED": .aed
            case "AFN": .afn
            case "ALL": .all
            case "AMD": .amd
            case "ANG": .ang
            case "AOA": .aoa
            case "ARS": .ars
            case "AUD": .aud
            case "AWG": .awg
            case "AZN": .azn
            case "BAM": .bam
            case "BBD": .bbd
            case "BDT": .bdt
            case "BGN": .bgn
            case "BHD": .bhd
            case "BIF": .bif
            case "BMD": .bmd
            case "BND": .bnd
            case "BOB": .bob
            case "BRL": .brl
            case "BSD": .bsd
            case "BTN": .btn
            case "BWP": .bwp
            case "BYN": .byn
            case "BZD": .bzd
            case "CAD": .cad
            case "CDF": .cdf
            case "CHF": .chf
            case "CLP": .clp
            case "CNY": .cny
            case "COP": .cop
            case "CRC": .crc
            case "CUC": .cuc
            case "CUP": .cup
            case "CVE": .cve
            case "CZK": .czk
            case "DJF": .djf
            case "DKK": .dkk
            case "DOP": .dop
            case "DZD": .dzd
            case "EGP": .egp
            case "ERN": .ern
            case "ETB": .etb
            case "EUR": .eur
            case "FJD": .fjd
            case "FKP": .fkp
            case "GBP": .gbp
            case "GEL": .gel
            case "GGP": .ggp
            case "GHS": .ghs
            case "GIP": .gip
            case "GMD": .gmd
            case "GNF": .gnf
            case "GTQ": .gtq
            case "GYD": .gyd
            case "HKD": .hkd
            case "HNL": .hnl
            case "HRK": .hrk
            case "HTG": .htg
            case "HUF": .huf
            case "IDR": .idr
            case "ILS": .ils
            case "IMP": .imp
            case "INR": .inr
            case "IQD": .iqd
            case "IRR": .irr
            case "ISK": .isk
            case "JEP": .jep
            case "JMD": .jmd
            case "JOD": .jod
            case "JPY": .jpy
            case "KES": .kes
            case "KGS": .kgs
            case "KHR": .khr
            case "KMF": .kmf
            case "KPW": .kpw
            case "KRW": .krw
            case "KWD": .kwd
            case "KYD": .kyd
            case "KZT": .kzt
            case "LAK": .lak
            case "LBP": .lbp
            case "LKR": .lkr
            case "LRD": .lrd
            case "LSL": .lsl
            case "LYD": .lyd
            case "MAD": .mad
            case "MDL": .mdl
            case "MGA": .mga
            case "MKD": .mkd
            case "MMK": .mmk
            case "MNT": .mnt
            case "MOP": .mop
            case "MRU": .mru
            case "MUR": .mur
            case "MVR": .mvr
            case "MWK": .mwk
            case "MXN": .mxn
            case "MYR": .myr
            case "MZN": .mzn
            case "NAD": .nad
            case "NGN": .ngn
            case "NIO": .nio
            case "NOK": .nok
            case "NPR": .npr
            case "NZD": .nzd
            case "OMR": .omr
            case "PAB": .pab
            case "PEN": .pen
            case "PGK": .pgk
            case "PHP": .php
            case "PKR": .pkr
            case "PLN": .pln
            case "PYG": .pyg
            case "QAR": .qar
            case "RON": .ron
            case "RSD": .rsd
            case "RUB": .rub
            case "RWF": .rwf
            case "SAR": .sar
            case "SBD": .sbd
            case "SCR": .scr
            case "SDG": .sdg
            case "SEK": .sek
            case "SGD": .sgd
            case "SHP": .shp
            case "SLL": .sll
            case "SOS": .sos
            case "SPL": .spl
            case "SRD": .srd
            case "STN": .stn
            case "SVC": .svc
            case "SYP": .syp
            case "SZL": .szl
            case "THB": .thb
            case "TJS": .tjs
            case "TMT": .tmt
            case "TND": .tnd
            case "TOP": .top
            case "TRY": .`try`
            case "TTD": .ttd
            case "TVD": .tvd
            case "TWD": .twd
            case "TZS": .tzs
            case "UAH": .uah
            case "UGX": .ugx
            case "USD": .usd
            case "UYU": .uyu
            case "UZS": .uzs
            case "VEF": .vef
            case "VND": .vnd
            case "VUV": .vuv
            case "WST": .wst
            case "XAF": .xaf
            case "XCD": .xcd
            case "XDR": .xdr
            case "XOF": .xof
            case "XPF": .xpf
            case "YER": .yer
            case "ZAR": .zar
            case "ZMW": .zmw
            case "ZMK": .zmk
            case "ZWD": .zwd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aed: "AED"
        case .afn: "AFN"
        case .all: "ALL"
        case .amd: "AMD"
        case .ang: "ANG"
        case .aoa: "AOA"
        case .ars: "ARS"
        case .aud: "AUD"
        case .awg: "AWG"
        case .azn: "AZN"
        case .bam: "BAM"
        case .bbd: "BBD"
        case .bdt: "BDT"
        case .bgn: "BGN"
        case .bhd: "BHD"
        case .bif: "BIF"
        case .bmd: "BMD"
        case .bnd: "BND"
        case .bob: "BOB"
        case .brl: "BRL"
        case .bsd: "BSD"
        case .btn: "BTN"
        case .bwp: "BWP"
        case .byn: "BYN"
        case .bzd: "BZD"
        case .cad: "CAD"
        case .cdf: "CDF"
        case .chf: "CHF"
        case .clp: "CLP"
        case .cny: "CNY"
        case .cop: "COP"
        case .crc: "CRC"
        case .cuc: "CUC"
        case .cup: "CUP"
        case .cve: "CVE"
        case .czk: "CZK"
        case .djf: "DJF"
        case .dkk: "DKK"
        case .dop: "DOP"
        case .dzd: "DZD"
        case .egp: "EGP"
        case .ern: "ERN"
        case .etb: "ETB"
        case .eur: "EUR"
        case .fjd: "FJD"
        case .fkp: "FKP"
        case .gbp: "GBP"
        case .gel: "GEL"
        case .ggp: "GGP"
        case .ghs: "GHS"
        case .gip: "GIP"
        case .gmd: "GMD"
        case .gnf: "GNF"
        case .gtq: "GTQ"
        case .gyd: "GYD"
        case .hkd: "HKD"
        case .hnl: "HNL"
        case .hrk: "HRK"
        case .htg: "HTG"
        case .huf: "HUF"
        case .idr: "IDR"
        case .ils: "ILS"
        case .imp: "IMP"
        case .inr: "INR"
        case .iqd: "IQD"
        case .irr: "IRR"
        case .isk: "ISK"
        case .jep: "JEP"
        case .jmd: "JMD"
        case .jod: "JOD"
        case .jpy: "JPY"
        case .kes: "KES"
        case .kgs: "KGS"
        case .khr: "KHR"
        case .kmf: "KMF"
        case .kpw: "KPW"
        case .krw: "KRW"
        case .kwd: "KWD"
        case .kyd: "KYD"
        case .kzt: "KZT"
        case .lak: "LAK"
        case .lbp: "LBP"
        case .lkr: "LKR"
        case .lrd: "LRD"
        case .lsl: "LSL"
        case .lyd: "LYD"
        case .mad: "MAD"
        case .mdl: "MDL"
        case .mga: "MGA"
        case .mkd: "MKD"
        case .mmk: "MMK"
        case .mnt: "MNT"
        case .mop: "MOP"
        case .mru: "MRU"
        case .mur: "MUR"
        case .mvr: "MVR"
        case .mwk: "MWK"
        case .mxn: "MXN"
        case .myr: "MYR"
        case .mzn: "MZN"
        case .nad: "NAD"
        case .ngn: "NGN"
        case .nio: "NIO"
        case .nok: "NOK"
        case .npr: "NPR"
        case .nzd: "NZD"
        case .omr: "OMR"
        case .pab: "PAB"
        case .pen: "PEN"
        case .pgk: "PGK"
        case .php: "PHP"
        case .pkr: "PKR"
        case .pln: "PLN"
        case .pyg: "PYG"
        case .qar: "QAR"
        case .ron: "RON"
        case .rsd: "RSD"
        case .rub: "RUB"
        case .rwf: "RWF"
        case .sar: "SAR"
        case .sbd: "SBD"
        case .scr: "SCR"
        case .sdg: "SDG"
        case .sek: "SEK"
        case .sgd: "SGD"
        case .shp: "SHP"
        case .sll: "SLL"
        case .sos: "SOS"
        case .spl: "SPL"
        case .srd: "SRD"
        case .stn: "STN"
        case .svc: "SVC"
        case .syp: "SYP"
        case .szl: "SZL"
        case .thb: "THB"
        case .tjs: "TJS"
        case .tmt: "TMT"
        case .tnd: "TND"
        case .top: "TOP"
        case .`try`: "TRY"
        case .ttd: "TTD"
        case .tvd: "TVD"
        case .twd: "TWD"
        case .tzs: "TZS"
        case .uah: "UAH"
        case .ugx: "UGX"
        case .usd: "USD"
        case .uyu: "UYU"
        case .uzs: "UZS"
        case .vef: "VEF"
        case .vnd: "VND"
        case .vuv: "VUV"
        case .wst: "WST"
        case .xaf: "XAF"
        case .xcd: "XCD"
        case .xdr: "XDR"
        case .xof: "XOF"
        case .xpf: "XPF"
        case .yer: "YER"
        case .zar: "ZAR"
        case .zmw: "ZMW"
        case .zmk: "ZMK"
        case .zwd: "ZWD"
        case .other(let value): value
        }
    }
}

extension Xero.Projects.Project.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INPROGRESS": .inprogress
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inprogress: "INPROGRESS"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Xero.Projects.Project {
    public enum CurrencyCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aed
        case afn
        case all
        case amd
        case ang
        case aoa
        case ars
        case aud
        case awg
        case azn
        case bam
        case bbd
        case bdt
        case bgn
        case bhd
        case bif
        case bmd
        case bnd
        case bob
        case brl
        case bsd
        case btn
        case bwp
        case byn
        case bzd
        case cad
        case cdf
        case chf
        case clp
        case cny
        case cop
        case crc
        case cuc
        case cup
        case cve
        case czk
        case djf
        case dkk
        case dop
        case dzd
        case egp
        case ern
        case etb
        case eur
        case fjd
        case fkp
        case gbp
        case gel
        case ggp
        case ghs
        case gip
        case gmd
        case gnf
        case gtq
        case gyd
        case hkd
        case hnl
        case hrk
        case htg
        case huf
        case idr
        case ils
        case imp
        case inr
        case iqd
        case irr
        case isk
        case jep
        case jmd
        case jod
        case jpy
        case kes
        case kgs
        case khr
        case kmf
        case kpw
        case krw
        case kwd
        case kyd
        case kzt
        case lak
        case lbp
        case lkr
        case lrd
        case lsl
        case lyd
        case mad
        case mdl
        case mga
        case mkd
        case mmk
        case mnt
        case mop
        case mru
        case mur
        case mvr
        case mwk
        case mxn
        case myr
        case mzn
        case nad
        case ngn
        case nio
        case nok
        case npr
        case nzd
        case omr
        case pab
        case pen
        case pgk
        case php
        case pkr
        case pln
        case pyg
        case qar
        case ron
        case rsd
        case rub
        case rwf
        case sar
        case sbd
        case scr
        case sdg
        case sek
        case sgd
        case shp
        case sll
        case sos
        case spl
        case srd
        case stn
        case svc
        case syp
        case szl
        case thb
        case tjs
        case tmt
        case tnd
        case top
        case `try`
        case ttd
        case tvd
        case twd
        case tzs
        case uah
        case ugx
        case usd
        case uyu
        case uzs
        case vef
        case vnd
        case vuv
        case wst
        case xaf
        case xcd
        case xdr
        case xof
        case xpf
        case yer
        case zar
        case zmw
        case zmk
        case zwd
        case other(String)
    }
}

extension Xero.Projects.Project {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inprogress
        case closed
        case other(String)
    }
}
